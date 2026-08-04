package localaccess

import (
	"context"
	"crypto/hmac"
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"sort"
	"strings"
	"sync"
	"time"

	"github.com/google/uuid"
)

type Policy struct {
	SelectionTTL        time.Duration
	MaximumGrantTTL     time.Duration
	MaximumFileBytes    int64
	MaximumPreviewFiles int
	AllowMove           bool
	AllowDelete         bool
}

func (p Policy) validate() error {
	if p.SelectionTTL <= 0 || p.MaximumGrantTTL <= 0 || p.MaximumFileBytes <= 0 || p.MaximumPreviewFiles <= 0 {
		return domainError(CodeInvalidArgument, "local access policy limits must be configured explicitly")
	}
	return nil
}

type Config struct {
	HostID           string
	Platform         Platform
	ServiceVersion   string
	ProtocolMajor    uint32
	ProtocolMinor    uint32
	DigestKey        []byte
	Policy           Policy
	Clock            func() time.Time
	IDGenerator      func() string
	IdentityVerifier ClientIdentityVerifier
	TicketVerifier   TicketVerifier
	Selector         FolderSelector
	Audit            AuditSink
}

type storedSelection struct {
	token         string
	officeID      string
	workContextID string
	userID        string
	displayName   string
	volumeKind    string
	root          rootIdentity
	expiresAt     time.Time
}

type storedGrant struct {
	summary FolderGrantSummary
	userID  string
	root    rootIdentity
	allowed map[FolderOperation]struct{}
}

type storedPreview struct {
	public        WritebackPreview
	officeID      string
	intentID      string
	grantID       string
	userID        string
	baseRevision  string
	changeSetHash string
	entries       []ChangeSetEntry
	state         LocalOperationState
	result        *WritebackApplyResult
}

type Service struct {
	mu         sync.RWMutex
	config     Config
	selections map[string]storedSelection
	grants     map[string]*storedGrant
	previews   map[string]*storedPreview
}

func NewService(config Config) (*Service, error) {
	if strings.TrimSpace(config.HostID) == "" || config.IdentityVerifier == nil || config.TicketVerifier == nil || config.Selector == nil || config.Audit == nil {
		return nil, domainError(CodeInvalidArgument, "local access service dependencies are incomplete")
	}
	if config.ProtocolMajor == 0 {
		return nil, domainError(CodeInvalidArgument, "protocol major must be non-zero")
	}
	if len(config.DigestKey) < 32 {
		return nil, domainError(CodeInvalidArgument, "digest key must contain at least 32 bytes")
	}
	if err := config.Policy.validate(); err != nil {
		return nil, err
	}
	if config.Clock == nil {
		config.Clock = time.Now
	}
	if config.IDGenerator == nil {
		config.IDGenerator = uuid.NewString
	}
	return &Service{
		config:     config,
		selections: make(map[string]storedSelection),
		grants:     make(map[string]*storedGrant),
		previews:   make(map[string]*storedPreview),
	}, nil
}

func (s *Service) GetHostStatus(ctx context.Context, request RequestContext) (HostStatus, error) {
	if _, err := s.authorizeClient(ctx, request); err != nil {
		return HostStatus{}, err
	}
	rows := s.config.Audit.List(AuditFilter{})
	var lastAuditAt *time.Time
	if len(rows) > 0 {
		value := rows[0].OccurredAt
		lastAuditAt = &value
	}
	return HostStatus{
		HostID:         s.config.HostID,
		Platform:       s.config.Platform,
		ServiceVersion: s.config.ServiceVersion,
		ProtocolMajor:  s.config.ProtocolMajor,
		ProtocolMinor:  s.config.ProtocolMinor,
		Capabilities: []string{
			"folder.select",
			"folder.grant",
			"folder.revoke",
			"writeback.preview",
			"writeback.apply",
			"audit.read",
		},
		SignatureState: SignatureVerified,
		Health:         HostHealthy,
		LastAuditAt:    lastAuditAt,
	}, nil
}

type SelectFolderRequest struct {
	Context              RequestContext
	OfficeID             string
	WorkContextID        string
	OperationTicket      string
	ForegroundUserAction bool
}

func (s *Service) SelectFolder(ctx context.Context, request SelectFolderRequest) (SelectionSummary, error) {
	identity, err := s.authorizeClient(ctx, request.Context)
	if err != nil {
		return SelectionSummary{}, err
	}
	if !request.ForegroundUserAction {
		return SelectionSummary{}, domainError(CodeOperationDenied, "folder selection requires a foreground user action")
	}
	if strings.TrimSpace(request.OfficeID) == "" || strings.TrimSpace(request.WorkContextID) == "" {
		return SelectionSummary{}, domainError(CodeInvalidArgument, "office and work context are required")
	}
	if _, err := s.config.TicketVerifier.VerifyAndConsume(ctx, request.OperationTicket, TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      request.OfficeID,
		UserID:        identity.UserID,
		HostID:        s.config.HostID,
		WorkContextID: request.WorkContextID,
	}); err != nil {
		s.audit(request.Context, "folder.select", "denied", request.OfficeID, request.WorkContextID, "", "", "operation ticket rejected")
		return SelectionSummary{}, err
	}

	selection, cancelled, err := s.config.Selector.SelectFolder(ctx)
	if err != nil {
		s.audit(request.Context, "folder.select", "failed", request.OfficeID, request.WorkContextID, "", "", "system folder selector failed")
		return SelectionSummary{}, err
	}
	if cancelled {
		s.audit(request.Context, "folder.select", "cancelled", request.OfficeID, request.WorkContextID, "", "", "user cancelled folder selection")
		return SelectionSummary{Cancelled: true}, nil
	}
	root, err := inspectRoot(selection.RootPath)
	if err != nil {
		s.audit(request.Context, "folder.select", "denied", request.OfficeID, request.WorkContextID, "", "", "selected folder failed safety validation")
		return SelectionSummary{}, err
	}

	token := s.config.IDGenerator()
	expiresAt := s.config.Clock().Add(s.config.Policy.SelectionTTL)
	logicalHint := "local-root:" + s.digest(token)[:12]
	s.mu.Lock()
	s.selections[token] = storedSelection{
		token:         token,
		officeID:      request.OfficeID,
		workContextID: request.WorkContextID,
		userID:        identity.UserID,
		displayName:   selection.DisplayName,
		volumeKind:    selection.VolumeKind,
		root:          root,
		expiresAt:     expiresAt,
	}
	s.mu.Unlock()
	s.audit(request.Context, "folder.select", "succeeded", request.OfficeID, request.WorkContextID, "", "", "folder selection token created")
	return SelectionSummary{
		SelectionToken:  token,
		DisplayName:     selection.DisplayName,
		LogicalRootHint: logicalHint,
		VolumeKind:      selection.VolumeKind,
		ExpiresAt:       expiresAt,
	}, nil
}

type CreateFolderGrantRequest struct {
	Context         RequestContext
	SelectionToken  string
	OfficeID        string
	WorkContextID   string
	Operations      []FolderOperation
	ExpiresAt       time.Time
	OperationTicket string
}

func (s *Service) CreateFolderGrant(ctx context.Context, request CreateFolderGrantRequest) (FolderGrantSummary, error) {
	identity, err := s.authorizeClient(ctx, request.Context)
	if err != nil {
		return FolderGrantSummary{}, err
	}
	now := s.config.Clock()
	if !request.ExpiresAt.After(now) || request.ExpiresAt.After(now.Add(s.config.Policy.MaximumGrantTTL)) {
		return FolderGrantSummary{}, domainError(CodeInvalidArgument, "grant expiry must be explicit and within the configured policy")
	}
	operations, allowed, err := s.validateOperations(request.Operations)
	if err != nil {
		return FolderGrantSummary{}, err
	}

	s.mu.RLock()
	selection, ok := s.selections[request.SelectionToken]
	s.mu.RUnlock()
	if !ok {
		return FolderGrantSummary{}, domainError(CodeSelectionExpired, "folder selection is unavailable")
	}
	if !selection.expiresAt.After(now) {
		s.mu.Lock()
		delete(s.selections, request.SelectionToken)
		s.mu.Unlock()
		return FolderGrantSummary{}, domainError(CodeSelectionExpired, "folder selection has expired")
	}
	if selection.officeID != request.OfficeID || selection.workContextID != request.WorkContextID || selection.userID != identity.UserID {
		return FolderGrantSummary{}, domainError(CodeOperationDenied, "folder selection scope does not match the grant request")
	}
	if err := selection.root.revalidate(); err != nil {
		return FolderGrantSummary{}, err
	}
	if _, err := s.config.TicketVerifier.VerifyAndConsume(ctx, request.OperationTicket, TicketExpectation{
		Action:        TicketCreateGrant,
		OfficeID:      request.OfficeID,
		UserID:        identity.UserID,
		HostID:        s.config.HostID,
		WorkContextID: request.WorkContextID,
	}); err != nil {
		s.audit(request.Context, "grant.create", "denied", request.OfficeID, request.WorkContextID, "", "", "operation ticket rejected")
		return FolderGrantSummary{}, err
	}

	grantID := s.config.IDGenerator()
	logicalRoot := "local-root:" + s.digest(grantID)[:16]
	summary := FolderGrantSummary{
		GrantID:       grantID,
		OfficeID:      request.OfficeID,
		WorkContextID: request.WorkContextID,
		HostID:        s.config.HostID,
		LogicalRoot:   logicalRoot,
		Operations:    operations,
		ExpiresAt:     request.ExpiresAt,
		State:         GrantActive,
		LocalDigest:   s.digest(grantID + "\x00" + selection.root.resolvedPath),
		Version:       1,
	}
	s.mu.Lock()
	delete(s.selections, request.SelectionToken)
	s.grants[grantID] = &storedGrant{summary: summary, userID: identity.UserID, root: selection.root, allowed: allowed}
	s.mu.Unlock()
	s.audit(request.Context, "grant.create", "succeeded", request.OfficeID, request.WorkContextID, grantID, "", fmt.Sprintf("grant created with %d operations", len(operations)))
	return cloneGrantSummary(summary), nil
}

func (s *Service) ListFolderGrants(ctx context.Context, request RequestContext, officeID, workContextID string, states []FolderGrantState) ([]FolderGrantSummary, error) {
	identity, err := s.authorizeClient(ctx, request)
	if err != nil {
		return nil, err
	}
	wantedStates := make(map[FolderGrantState]struct{}, len(states))
	for _, state := range states {
		wantedStates[state] = struct{}{}
	}

	now := s.config.Clock()
	s.mu.Lock()
	defer s.mu.Unlock()
	result := make([]FolderGrantSummary, 0)
	for _, grant := range s.grants {
		if grant.userID != identity.UserID || grant.summary.OfficeID != officeID {
			continue
		}
		if workContextID != "" && grant.summary.WorkContextID != workContextID {
			continue
		}
		s.refreshGrantStateLocked(grant, now)
		if len(wantedStates) > 0 {
			if _, ok := wantedStates[grant.summary.State]; !ok {
				continue
			}
		}
		result = append(result, cloneGrantSummary(grant.summary))
	}
	sort.Slice(result, func(i, j int) bool { return result[i].GrantID < result[j].GrantID })
	return result, nil
}

func (s *Service) RevokeFolderGrant(ctx context.Context, request RequestContext, officeID, grantID, reason string) (FolderGrantSummary, string, error) {
	identity, err := s.authorizeClient(ctx, request)
	if err != nil {
		return FolderGrantSummary{}, "", err
	}
	s.mu.Lock()
	grant, ok := s.grants[grantID]
	if !ok || grant.userID != identity.UserID || grant.summary.OfficeID != officeID {
		s.mu.Unlock()
		return FolderGrantSummary{}, "", domainError(CodeGrantNotFound, "folder grant is unavailable")
	}
	if grant.summary.State != GrantRevoked {
		grant.summary.State = GrantRevoked
		grant.summary.Version++
	}
	summary := cloneGrantSummary(grant.summary)
	s.mu.Unlock()
	auditID := s.audit(request, "grant.revoke", "succeeded", officeID, grant.summary.WorkContextID, grantID, "", "grant revoked: "+safeReason(reason))
	return summary, auditID, nil
}

func (s *Service) GetLocalAuditSummary(ctx context.Context, request RequestContext, filter AuditFilter) ([]AuditRow, error) {
	identity, err := s.authorizeClient(ctx, request)
	if err != nil {
		return nil, err
	}
	if identity.UserID == "" || filter.OfficeID == "" {
		return nil, domainError(CodeInvalidArgument, "audit scope requires an office")
	}
	return s.config.Audit.List(filter), nil
}

func (s *Service) authorizeClient(ctx context.Context, request RequestContext) (ClientIdentity, error) {
	if strings.TrimSpace(request.IPCTicket) == "" {
		return ClientIdentity{}, domainError(CodeClientUntrusted, "IPC session ticket is required")
	}
	return s.config.IdentityVerifier.Verify(ctx, request.IPCTicket, request.UserID)
}

func (s *Service) validateOperations(values []FolderOperation) ([]FolderOperation, map[FolderOperation]struct{}, error) {
	if len(values) == 0 {
		return nil, nil, domainError(CodeInvalidArgument, "at least one folder operation is required")
	}
	allowed := make(map[FolderOperation]struct{}, len(values))
	for _, operation := range values {
		switch operation {
		case OperationRead, OperationModify, OperationCreate:
		case OperationMove:
			if !s.config.Policy.AllowMove {
				return nil, nil, domainError(CodeOperationDenied, "move is disabled by local policy")
			}
		case OperationDelete:
			if !s.config.Policy.AllowDelete {
				return nil, nil, domainError(CodeOperationDenied, "delete is disabled by local policy")
			}
		default:
			return nil, nil, domainError(CodeInvalidArgument, "folder operation is not supported")
		}
		allowed[operation] = struct{}{}
	}
	operations := make([]FolderOperation, 0, len(allowed))
	for operation := range allowed {
		operations = append(operations, operation)
	}
	sort.Slice(operations, func(i, j int) bool { return operations[i] < operations[j] })
	return operations, allowed, nil
}

func (s *Service) refreshGrantStateLocked(grant *storedGrant, now time.Time) {
	if grant.summary.State != GrantActive {
		return
	}
	if !grant.summary.ExpiresAt.After(now) {
		grant.summary.State = GrantExpired
		grant.summary.Version++
		return
	}
	if err := grant.root.revalidate(); err != nil {
		grant.summary.State = GrantInvalid
		grant.summary.Version++
	}
}

func (s *Service) activeGrantLocked(grantID, officeID, workContextID, userID string, now time.Time) (*storedGrant, error) {
	grant, ok := s.grants[grantID]
	if !ok || grant.userID != userID || grant.summary.OfficeID != officeID || (workContextID != "" && grant.summary.WorkContextID != workContextID) {
		return nil, domainError(CodeGrantNotFound, "folder grant is unavailable")
	}
	s.refreshGrantStateLocked(grant, now)
	if grant.summary.State != GrantActive {
		return nil, domainError(CodeGrantInactive, "folder grant is not active")
	}
	return grant, nil
}

func (s *Service) digest(value string) string {
	hasher := hmac.New(sha256.New, s.config.DigestKey)
	_, _ = hasher.Write([]byte(value))
	return hex.EncodeToString(hasher.Sum(nil))
}

func (s *Service) audit(request RequestContext, action, result, officeID, workContextID, grantID, intentID, summary string) string {
	auditID := s.config.IDGenerator()
	_ = s.config.Audit.Append(AuditRow{
		AuditID:       auditID,
		TraceID:       request.TraceID,
		Action:        action,
		Result:        result,
		OfficeID:      officeID,
		WorkContextID: workContextID,
		GrantID:       grantID,
		IntentID:      intentID,
		SafeSummary:   summary,
		OccurredAt:    s.config.Clock(),
	})
	return auditID
}

func cloneGrantSummary(value FolderGrantSummary) FolderGrantSummary {
	value.Operations = append([]FolderOperation(nil), value.Operations...)
	return value
}

func safeReason(reason string) string {
	trimmed := strings.TrimSpace(reason)
	if len(trimmed) > 120 {
		trimmed = trimmed[:120]
	}
	return sanitizeAuditSummary(trimmed)
}
