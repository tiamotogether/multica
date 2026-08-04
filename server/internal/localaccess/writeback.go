package localaccess

import (
	"context"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"sort"
	"strconv"
	"strings"
)

type PrepareWritebackRequest struct {
	Context         RequestContext
	OfficeID        string
	IntentID        string
	GrantID         string
	BaseRevision    string
	ChangeSetHash   string
	Entries         []ChangeSetEntry
	OperationTicket string
}

func (s *Service) PrepareWriteback(ctx context.Context, request PrepareWritebackRequest) (WritebackPreview, error) {
	identity, err := s.authorizeClient(ctx, request.Context)
	if err != nil {
		return WritebackPreview{}, err
	}
	if request.OfficeID == "" || request.IntentID == "" || request.GrantID == "" || request.BaseRevision == "" || request.ChangeSetHash == "" {
		return WritebackPreview{}, domainError(CodeInvalidArgument, "writeback scope, baseline, and change set are required")
	}
	if len(request.Entries) == 0 || len(request.Entries) > s.config.Policy.MaximumPreviewFiles {
		return WritebackPreview{}, domainError(CodeInvalidArgument, "writeback entry count is outside the configured policy")
	}
	if _, err := s.config.TicketVerifier.VerifyAndConsume(ctx, request.OperationTicket, TicketExpectation{
		Action:   TicketPrepareWriteback,
		OfficeID: request.OfficeID,
		UserID:   identity.UserID,
		HostID:   s.config.HostID,
		GrantID:  request.GrantID,
		IntentID: request.IntentID,
	}); err != nil {
		s.audit(request.Context, "writeback.prepare", "denied", request.OfficeID, "", request.GrantID, request.IntentID, "operation ticket rejected")
		return WritebackPreview{}, err
	}

	s.mu.Lock()
	grant, err := s.activeGrantLocked(request.GrantID, request.OfficeID, "", identity.UserID, s.config.Clock())
	if err != nil {
		s.mu.Unlock()
		return WritebackPreview{}, err
	}
	publicEntries, counts, normalizedEntries, err := s.buildPreviewEntries(grant, request.Entries)
	if err != nil {
		s.mu.Unlock()
		s.audit(request.Context, "writeback.prepare", "conflict", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, "writeback baseline or path validation failed")
		return WritebackPreview{}, err
	}

	previewID := s.config.IDGenerator()
	operationID := s.config.IDGenerator()
	digestInput := request.OfficeID + "\x00" + request.IntentID + "\x00" + request.GrantID + "\x00" + request.BaseRevision + "\x00" + request.ChangeSetHash
	for _, entry := range publicEntries {
		digestInput += "\x00" + entry.LogicalPath + "\x00" + string(entry.Operation) + "\x00" + entry.BeforeHash + "\x00" + entry.AfterHash
	}
	preview := WritebackPreview{
		PreviewID:     previewID,
		PreviewDigest: s.digest(digestInput),
		Version:       1,
		Counts:        counts,
		Entries:       publicEntries,
		OperationID:   operationID,
	}
	s.previews[previewID] = &storedPreview{
		public:        preview,
		officeID:      request.OfficeID,
		intentID:      request.IntentID,
		grantID:       request.GrantID,
		userID:        identity.UserID,
		baseRevision:  request.BaseRevision,
		changeSetHash: request.ChangeSetHash,
		entries:       normalizedEntries,
		state:         LocalOperationPending,
	}
	s.mu.Unlock()
	s.audit(request.Context, "writeback.prepare", "succeeded", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, fmt.Sprintf("preview contains %d safe entries", len(publicEntries)))
	return clonePreview(preview), nil
}

func (s *Service) GetWritebackPreview(ctx context.Context, request RequestContext, previewID string, offset, pageSize int) ([]WritebackPreviewEntry, *int, error) {
	identity, err := s.authorizeClient(ctx, request)
	if err != nil {
		return nil, nil, err
	}
	if offset < 0 || pageSize <= 0 {
		return nil, nil, domainError(CodeInvalidArgument, "preview cursor and page size are invalid")
	}
	s.mu.RLock()
	preview, ok := s.previews[previewID]
	if !ok || preview.userID != identity.UserID {
		s.mu.RUnlock()
		return nil, nil, domainError(CodeOperationNotFound, "writeback preview is unavailable")
	}
	entries := clonePreviewEntries(preview.public.Entries)
	s.mu.RUnlock()
	if offset >= len(entries) {
		return []WritebackPreviewEntry{}, nil, nil
	}
	end := offset + pageSize
	if end > len(entries) {
		end = len(entries)
	}
	var next *int
	if end < len(entries) {
		value := end
		next = &value
	}
	return entries[offset:end], next, nil
}

type ApplyWritebackRequest struct {
	Context        RequestContext
	OfficeID       string
	IntentID       string
	GrantID        string
	PreviewID      string
	PreviewVersion uint64
	ApplyTicket    string
	OperationID    string
}

func (s *Service) ApplyWriteback(ctx context.Context, request ApplyWritebackRequest) (WritebackApplyResult, error) {
	identity, err := s.authorizeClient(ctx, request.Context)
	if err != nil {
		return WritebackApplyResult{}, err
	}

	s.mu.Lock()
	preview, ok := s.previews[request.PreviewID]
	if !ok || preview.userID != identity.UserID || preview.officeID != request.OfficeID || preview.intentID != request.IntentID || preview.grantID != request.GrantID {
		s.mu.Unlock()
		return WritebackApplyResult{}, domainError(CodeOperationNotFound, "writeback preview is unavailable")
	}
	if preview.public.Version != request.PreviewVersion || preview.public.OperationID != request.OperationID {
		s.mu.Unlock()
		return WritebackApplyResult{}, domainError(CodeBaselineConflict, "writeback preview version or operation does not match")
	}
	if preview.result != nil {
		result := *preview.result
		s.mu.Unlock()
		return result, nil
	}
	switch preview.state {
	case LocalOperationPending:
	case LocalOperationRunning:
		s.mu.Unlock()
		return WritebackApplyResult{}, domainError(CodeResultUnknown, "writeback is already running and must not be replayed")
	case LocalOperationCancelled:
		s.mu.Unlock()
		return WritebackApplyResult{}, domainError(CodeOperationDenied, "cancelled writeback cannot be applied")
	default:
		s.mu.Unlock()
		return WritebackApplyResult{}, domainError(CodeResultUnknown, "writeback is terminal without a replayable result")
	}
	grant, err := s.activeGrantLocked(request.GrantID, request.OfficeID, "", identity.UserID, s.config.Clock())
	if err != nil {
		s.mu.Unlock()
		return WritebackApplyResult{}, err
	}
	if _, err := s.config.TicketVerifier.VerifyAndConsume(ctx, request.ApplyTicket, TicketExpectation{
		Action:   TicketApplyWriteback,
		OfficeID: request.OfficeID,
		UserID:   identity.UserID,
		HostID:   s.config.HostID,
		GrantID:  request.GrantID,
		IntentID: request.IntentID,
	}); err != nil {
		s.mu.Unlock()
		s.audit(request.Context, "writeback.apply", "denied", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, "apply ticket rejected")
		return WritebackApplyResult{}, err
	}

	if _, _, _, err := s.buildPreviewEntries(grant, preview.entries); err != nil {
		result := WritebackApplyResult{
			Result:        WritebackConflict,
			ResultDigest:  s.digest(request.OperationID + "\x00conflict"),
			SafeSummary:   "writeback baseline changed before apply",
			LocalAuditRef: s.audit(request.Context, "writeback.apply", "conflict", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, "writeback baseline changed before apply"),
		}
		preview.state = LocalOperationConflict
		preview.result = &result
		s.mu.Unlock()
		return result, nil
	}

	preview.state = LocalOperationRunning
	entries := cloneChangeSetEntries(preview.entries)
	root := grant.root
	s.mu.Unlock()

	applyErr, rollbackErr := s.applyEntries(root, request.OperationID, entries)
	s.mu.Lock()
	defer s.mu.Unlock()
	if applyErr != nil {
		if rollbackErr != nil {
			result := WritebackApplyResult{
				Result:        WritebackUnknown,
				ResultDigest:  s.digest(request.OperationID + "\x00unknown"),
				SafeSummary:   "writeback result requires manual verification",
				LocalAuditRef: s.audit(request.Context, "writeback.apply", "unknown", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, "writeback rollback could not establish a known result"),
			}
			preview.state = LocalOperationUnknown
			preview.result = &result
			return result, nil
		}
		result := WritebackApplyResult{
			Result:        WritebackFailed,
			ResultDigest:  s.digest(request.OperationID + "\x00failed"),
			SafeSummary:   "writeback failed without retained source changes",
			LocalAuditRef: s.audit(request.Context, "writeback.apply", "failed", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, "writeback failed and rollback completed"),
		}
		preview.state = LocalOperationFailed
		preview.result = &result
		return result, nil
	}

	result := WritebackApplyResult{
		Result:        WritebackSucceeded,
		ResultDigest:  s.digest(request.OperationID + "\x00" + preview.public.PreviewDigest + "\x00succeeded"),
		SafeSummary:   fmt.Sprintf("writeback applied %d approved entries", len(entries)),
		LocalAuditRef: s.audit(request.Context, "writeback.apply", "succeeded", request.OfficeID, grant.summary.WorkContextID, request.GrantID, request.IntentID, fmt.Sprintf("writeback applied %d approved entries", len(entries))),
	}
	preview.state = LocalOperationSucceeded
	preview.result = &result
	return result, nil
}

func (s *Service) CancelLocalOperation(ctx context.Context, request RequestContext, operationID string) (LocalOperationState, error) {
	identity, err := s.authorizeClient(ctx, request)
	if err != nil {
		return "", err
	}
	s.mu.Lock()
	defer s.mu.Unlock()
	var operation *storedPreview
	for _, preview := range s.previews {
		if preview.public.OperationID == operationID && preview.userID == identity.UserID {
			operation = preview
			break
		}
	}
	if operation == nil {
		return "", domainError(CodeOperationNotFound, "local operation is unavailable")
	}
	switch operation.state {
	case LocalOperationPending:
		operation.state = LocalOperationCancelled
		return LocalOperationCancelled, nil
	case LocalOperationRunning:
		return LocalOperationUnknown, domainError(CodeResultUnknown, "running writeback cannot be reported as cancelled")
	default:
		return operation.state, nil
	}
}

func (s *Service) buildPreviewEntries(grant *storedGrant, entries []ChangeSetEntry) ([]WritebackPreviewEntry, WritebackCounts, []ChangeSetEntry, error) {
	seenTargets := make(map[string]struct{}, len(entries))
	publicEntries := make([]WritebackPreviewEntry, 0, len(entries))
	normalizedEntries := make([]ChangeSetEntry, 0, len(entries))
	var counts WritebackCounts
	for _, sourceEntry := range entries {
		entry := sourceEntry
		entry.LogicalPath = normalizeLogicalPath(entry.LogicalPath)
		entry.FromLogicalPath = normalizeLogicalPath(entry.FromLogicalPath)
		entry.Content = append([]byte(nil), sourceEntry.Content...)
		if err := validateLogicalPath(entry.LogicalPath); err != nil {
			return nil, WritebackCounts{}, nil, err
		}
		if _, duplicate := seenTargets[entry.LogicalPath]; duplicate {
			return nil, WritebackCounts{}, nil, domainError(CodeInvalidArgument, "writeback contains duplicate target paths")
		}
		seenTargets[entry.LogicalPath] = struct{}{}
		if int64(len(entry.Content)) > s.config.Policy.MaximumFileBytes {
			return nil, WritebackCounts{}, nil, domainError(CodeOperationDenied, "writeback content exceeds the configured size policy")
		}

		preview, err := s.inspectChangeEntry(grant, entry)
		if err != nil {
			return nil, WritebackCounts{}, nil, err
		}
		switch entry.Operation {
		case WritebackCreate:
			counts.Created++
		case WritebackModify:
			counts.Modified++
		case WritebackMove:
			counts.Moved++
		case WritebackDelete:
			counts.Deleted++
		}
		publicEntries = append(publicEntries, preview)
		normalizedEntries = append(normalizedEntries, entry)
	}
	sort.SliceStable(publicEntries, func(i, j int) bool { return publicEntries[i].LogicalPath < publicEntries[j].LogicalPath })
	sort.SliceStable(normalizedEntries, func(i, j int) bool { return normalizedEntries[i].LogicalPath < normalizedEntries[j].LogicalPath })
	return publicEntries, counts, normalizedEntries, nil
}

func (s *Service) inspectChangeEntry(grant *storedGrant, entry ChangeSetEntry) (WritebackPreviewEntry, error) {
	requiredOperation := map[WritebackOperation]FolderOperation{
		WritebackCreate: OperationCreate,
		WritebackModify: OperationModify,
		WritebackMove:   OperationMove,
		WritebackDelete: OperationDelete,
	}[entry.Operation]
	if requiredOperation == "" {
		return WritebackPreviewEntry{}, domainError(CodeInvalidArgument, "writeback operation is not supported")
	}
	if _, ok := grant.allowed[requiredOperation]; !ok {
		return WritebackPreviewEntry{}, domainError(CodeOperationDenied, "writeback operation is outside the folder grant")
	}
	if err := grant.root.revalidate(); err != nil {
		return WritebackPreviewEntry{}, err
	}

	preview := WritebackPreviewEntry{
		LogicalPath:     entry.LogicalPath,
		Operation:       entry.Operation,
		FromLogicalPath: entry.FromLogicalPath,
		MediaType:       entry.MediaType,
		Size:            int64(len(entry.Content)),
	}
	target, err := grant.root.resolve(entry.LogicalPath, true)
	if err != nil {
		return WritebackPreviewEntry{}, err
	}
	switch entry.Operation {
	case WritebackCreate:
		if _, err := os.Lstat(target); err == nil || !errors.Is(err, os.ErrNotExist) {
			return WritebackPreviewEntry{}, domainError(CodeBaselineConflict, "create target already exists or cannot be inspected")
		}
		preview.AfterHash = hashBytes(entry.Content)
	case WritebackModify:
		beforeHash, _, err := hashFile(target, s.config.Policy.MaximumFileBytes)
		if err != nil {
			return WritebackPreviewEntry{}, wrapDomainError(CodeBaselineConflict, "modify baseline cannot be read", err)
		}
		if entry.ExpectedBeforeHash == "" || !secureEqual(beforeHash, entry.ExpectedBeforeHash) {
			return WritebackPreviewEntry{}, domainError(CodeBaselineConflict, "modify baseline hash changed")
		}
		preview.BeforeHash = beforeHash
		preview.AfterHash = hashBytes(entry.Content)
	case WritebackMove:
		if entry.FromLogicalPath == "" {
			return WritebackPreviewEntry{}, domainError(CodeInvalidArgument, "move requires a source logical path")
		}
		if err := validateLogicalPath(entry.FromLogicalPath); err != nil {
			return WritebackPreviewEntry{}, err
		}
		source, err := grant.root.resolve(entry.FromLogicalPath, false)
		if err != nil {
			return WritebackPreviewEntry{}, err
		}
		beforeHash, size, err := hashFile(source, s.config.Policy.MaximumFileBytes)
		if err != nil {
			return WritebackPreviewEntry{}, wrapDomainError(CodeBaselineConflict, "move source baseline cannot be read", err)
		}
		if entry.ExpectedBeforeHash == "" || !secureEqual(beforeHash, entry.ExpectedBeforeHash) {
			return WritebackPreviewEntry{}, domainError(CodeBaselineConflict, "move source baseline hash changed")
		}
		if _, err := os.Lstat(target); err == nil || !errors.Is(err, os.ErrNotExist) {
			return WritebackPreviewEntry{}, domainError(CodeBaselineConflict, "move target already exists or cannot be inspected")
		}
		preview.BeforeHash = beforeHash
		preview.AfterHash = beforeHash
		preview.Size = size
	case WritebackDelete:
		beforeHash, size, err := hashFile(target, s.config.Policy.MaximumFileBytes)
		if err != nil {
			return WritebackPreviewEntry{}, wrapDomainError(CodeBaselineConflict, "delete baseline cannot be read", err)
		}
		if entry.ExpectedBeforeHash == "" || !secureEqual(beforeHash, entry.ExpectedBeforeHash) {
			return WritebackPreviewEntry{}, domainError(CodeBaselineConflict, "delete baseline hash changed")
		}
		preview.BeforeHash = beforeHash
		preview.Size = size
	}
	return preview, nil
}

type appliedChange struct {
	operation WritebackOperation
	target    string
	source    string
	backup    string
}

func (s *Service) applyEntries(root rootIdentity, operationID string, entries []ChangeSetEntry) (error, error) {
	if err := root.revalidate(); err != nil {
		return err, nil
	}
	journalRoot, err := prepareJournalRoot(root, s.digest(operationID + "\x00journal")[:32])
	if err != nil {
		return err, nil
	}
	changes := make([]appliedChange, 0, len(entries))
	for index, entry := range entries {
		if err := root.revalidate(); err != nil {
			return err, rollbackChanges(changes)
		}
		target, err := root.resolve(entry.LogicalPath, true)
		if err != nil {
			return err, rollbackChanges(changes)
		}
		backup := filepath.Join(journalRoot, strconv.Itoa(index)+".bak")
		change := appliedChange{operation: entry.Operation, target: target, backup: backup}
		switch entry.Operation {
		case WritebackCreate:
			changes = append(changes, change)
			err = writeNewFile(target, entry.Content, 0o600)
		case WritebackModify:
			err = copyFile(target, backup)
			if err == nil {
				changes = append(changes, change)
				err = replaceFileRecoverably(target, entry.Content)
			}
		case WritebackMove:
			change.source, err = root.resolve(entry.FromLogicalPath, false)
			if err == nil {
				err = os.MkdirAll(filepath.Dir(target), 0o700)
			}
			if err == nil {
				changes = append(changes, change)
				err = os.Rename(change.source, target)
			}
		case WritebackDelete:
			changes = append(changes, change)
			err = os.Rename(target, backup)
		}
		if err != nil {
			return err, rollbackChanges(changes)
		}
	}
	if err := os.RemoveAll(journalRoot); err != nil {
		return nil, nil
	}
	return nil, nil
}

func prepareJournalRoot(root rootIdentity, operationKey string) (string, error) {
	base := filepath.Join(root.resolvedPath, ".gaea-writeback")
	if err := os.Mkdir(base, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
		return "", err
	}
	if err := requireSafeJournalDirectory(root, base); err != nil {
		return "", err
	}
	journal := filepath.Join(base, operationKey)
	if err := os.Mkdir(journal, 0o700); err != nil && !errors.Is(err, os.ErrExist) {
		return "", err
	}
	if err := requireSafeJournalDirectory(root, journal); err != nil {
		return "", err
	}
	return journal, nil
}

func requireSafeJournalDirectory(root rootIdentity, path string) error {
	info, err := os.Lstat(path)
	if err != nil {
		return err
	}
	if !info.IsDir() || info.Mode()&os.ModeSymlink != 0 {
		return domainError(CodePathOutsideGrant, "local writeback journal is not a safe directory")
	}
	resolved, err := filepath.EvalSymlinks(path)
	if err != nil {
		return err
	}
	if !pathWithinRoot(root.resolvedPath, resolved) {
		return domainError(CodePathOutsideGrant, "local writeback journal leaves the authorized folder")
	}
	return nil
}

func rollbackChanges(changes []appliedChange) error {
	var rollbackErrors []error
	for index := len(changes) - 1; index >= 0; index-- {
		change := changes[index]
		var err error
		switch change.operation {
		case WritebackCreate:
			err = os.Remove(change.target)
		case WritebackModify:
			err = restoreFile(change.backup, change.target)
		case WritebackMove:
			err = os.Rename(change.target, change.source)
		case WritebackDelete:
			err = os.Rename(change.backup, change.target)
		}
		if err != nil && !errors.Is(err, os.ErrNotExist) {
			rollbackErrors = append(rollbackErrors, err)
		}
	}
	return errors.Join(rollbackErrors...)
}

func writeNewFile(target string, content []byte, mode os.FileMode) error {
	if err := os.MkdirAll(filepath.Dir(target), 0o700); err != nil {
		return err
	}
	file, err := os.OpenFile(target, os.O_WRONLY|os.O_CREATE|os.O_EXCL, mode)
	if err != nil {
		return err
	}
	if _, err := file.Write(content); err != nil {
		_ = file.Close()
		_ = os.Remove(target)
		return err
	}
	if err := file.Sync(); err != nil {
		_ = file.Close()
		_ = os.Remove(target)
		return err
	}
	return file.Close()
}

func replaceFileRecoverably(target string, content []byte) error {
	info, err := os.Stat(target)
	if err != nil {
		return err
	}
	temporary, err := os.CreateTemp(filepath.Dir(target), ".gaea-writeback-*")
	if err != nil {
		return err
	}
	temporaryPath := temporary.Name()
	defer os.Remove(temporaryPath)
	if err := temporary.Chmod(info.Mode().Perm()); err != nil {
		_ = temporary.Close()
		return err
	}
	if _, err := temporary.Write(content); err != nil {
		_ = temporary.Close()
		return err
	}
	if err := temporary.Sync(); err != nil {
		_ = temporary.Close()
		return err
	}
	if err := temporary.Close(); err != nil {
		return err
	}
	if err := os.Remove(target); err != nil {
		return err
	}
	return os.Rename(temporaryPath, target)
}

func copyFile(source, destination string) error {
	input, err := os.Open(source)
	if err != nil {
		return err
	}
	defer input.Close()
	info, err := input.Stat()
	if err != nil {
		return err
	}
	output, err := os.OpenFile(destination, os.O_WRONLY|os.O_CREATE|os.O_EXCL, info.Mode().Perm())
	if err != nil {
		return err
	}
	if _, err := io.Copy(output, input); err != nil {
		_ = output.Close()
		return err
	}
	if err := output.Sync(); err != nil {
		_ = output.Close()
		return err
	}
	return output.Close()
}

func restoreFile(backup, target string) error {
	content, err := os.ReadFile(backup)
	if err != nil {
		return err
	}
	if _, err := os.Stat(target); errors.Is(err, os.ErrNotExist) {
		info, statErr := os.Stat(backup)
		if statErr != nil {
			return statErr
		}
		return writeNewFile(target, content, info.Mode().Perm())
	}
	return replaceFileRecoverably(target, content)
}

func normalizeLogicalPath(value string) string {
	return strings.TrimPrefix(filepath.ToSlash(strings.ReplaceAll(strings.TrimSpace(value), `\`, "/")), "./")
}

func clonePreview(value WritebackPreview) WritebackPreview {
	value.Entries = clonePreviewEntries(value.Entries)
	return value
}

func clonePreviewEntries(values []WritebackPreviewEntry) []WritebackPreviewEntry {
	return append([]WritebackPreviewEntry(nil), values...)
}

func cloneChangeSetEntries(values []ChangeSetEntry) []ChangeSetEntry {
	result := make([]ChangeSetEntry, len(values))
	for index, value := range values {
		result[index] = value
		result[index].Content = append([]byte(nil), value.Content...)
	}
	return result
}
