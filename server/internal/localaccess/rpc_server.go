package localaccess

import (
	"context"
	"errors"
	"strconv"
	"time"

	"github.com/google/uuid"
	localaccessv1 "github.com/multica-ai/multica/server/internal/localaccess/rpc/v1"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/status"
	"google.golang.org/protobuf/types/known/timestamppb"
)

type RPCServer struct {
	localaccessv1.UnimplementedLocalAccessServer
	service       *Service
	protocolMajor uint32
	protocolMinor uint32
}

func NewRPCServer(service *Service, protocolMajor, protocolMinor uint32) (*RPCServer, error) {
	if service == nil || protocolMajor == 0 {
		return nil, domainError(CodeInvalidArgument, "RPC server configuration is incomplete")
	}
	return &RPCServer{service: service, protocolMajor: protocolMajor, protocolMinor: protocolMinor}, nil
}

func (s *RPCServer) GetHostStatus(ctx context.Context, request *localaccessv1.GetHostStatusRequest) (*localaccessv1.GetHostStatusResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	host, err := s.service.GetHostStatus(ctx, requestContext)
	if err != nil {
		return nil, rpcError(err)
	}
	response := &localaccessv1.GetHostStatusResponse{
		Meta:           s.responseMeta(requestContext),
		HostId:         host.HostID,
		Platform:       rpcPlatform(host.Platform),
		ServiceVersion: host.ServiceVersion,
		ProtocolMajor:  host.ProtocolMajor,
		ProtocolMinor:  host.ProtocolMinor,
		Capabilities:   append([]string(nil), host.Capabilities...),
		SignatureState: rpcSignatureState(host.SignatureState),
		Health:         rpcHostHealth(host.Health),
	}
	if host.LastAuditAt != nil {
		response.LastAuditAt = timestamppb.New(*host.LastAuditAt)
	}
	return response, nil
}

func (s *RPCServer) SelectFolder(ctx context.Context, request *localaccessv1.SelectFolderRequest) (*localaccessv1.SelectFolderResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	selection, err := s.service.SelectFolder(ctx, SelectFolderRequest{
		Context:              requestContext,
		OfficeID:             request.GetOfficeId(),
		WorkContextID:        request.GetWorkContextId(),
		OperationTicket:      request.GetOperationTicket(),
		ForegroundUserAction: request.GetForegroundUserAction(),
	})
	if err != nil {
		return nil, rpcError(err)
	}
	response := &localaccessv1.SelectFolderResponse{
		Meta:            s.responseMeta(requestContext),
		Cancelled:       selection.Cancelled,
		SelectionToken:  selection.SelectionToken,
		DisplayName:     selection.DisplayName,
		LogicalRootHint: selection.LogicalRootHint,
		VolumeKind:      selection.VolumeKind,
	}
	if !selection.ExpiresAt.IsZero() {
		response.ExpiresAt = timestamppb.New(selection.ExpiresAt)
	}
	return response, nil
}

func (s *RPCServer) CreateFolderGrant(ctx context.Context, request *localaccessv1.CreateFolderGrantRequest) (*localaccessv1.CreateFolderGrantResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), request.GetUserId())
	if err != nil {
		return nil, err
	}
	expiresAt, err := requiredTimestamp(request.GetExpiresAt(), "grant expiry")
	if err != nil {
		return nil, err
	}
	operations := make([]FolderOperation, 0, len(request.GetOperations()))
	for _, operation := range request.GetOperations() {
		converted, err := folderOperationFromRPC(operation)
		if err != nil {
			return nil, err
		}
		operations = append(operations, converted)
	}
	grant, err := s.service.CreateFolderGrant(ctx, CreateFolderGrantRequest{
		Context:         requestContext,
		SelectionToken:  request.GetSelectionToken(),
		OfficeID:        request.GetOfficeId(),
		WorkContextID:   request.GetWorkContextId(),
		Operations:      operations,
		ExpiresAt:       expiresAt,
		OperationTicket: request.GetOperationTicket(),
	})
	if err != nil {
		return nil, rpcError(err)
	}
	return &localaccessv1.CreateFolderGrantResponse{
		Meta:  s.responseMeta(requestContext),
		Grant: grantToRPC(grant),
	}, nil
}

func (s *RPCServer) ListFolderGrants(ctx context.Context, request *localaccessv1.ListFolderGrantsRequest) (*localaccessv1.ListFolderGrantsResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	states := make([]FolderGrantState, 0, len(request.GetStates()))
	for _, state := range request.GetStates() {
		converted, err := grantStateFromRPC(state)
		if err != nil {
			return nil, err
		}
		states = append(states, converted)
	}
	grants, err := s.service.ListFolderGrants(ctx, requestContext, request.GetOfficeId(), request.GetWorkContextId(), states)
	if err != nil {
		return nil, rpcError(err)
	}
	response := &localaccessv1.ListFolderGrantsResponse{Meta: s.responseMeta(requestContext)}
	for _, grant := range grants {
		response.Grants = append(response.Grants, grantToRPC(grant))
	}
	return response, nil
}

func (s *RPCServer) RevokeFolderGrant(ctx context.Context, request *localaccessv1.RevokeFolderGrantRequest) (*localaccessv1.RevokeFolderGrantResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	grant, auditRef, err := s.service.RevokeFolderGrant(
		ctx,
		requestContext,
		request.GetOfficeId(),
		request.GetGrantId(),
		request.GetReason(),
	)
	if err != nil {
		return nil, rpcError(err)
	}
	return &localaccessv1.RevokeFolderGrantResponse{
		Meta:          s.responseMeta(requestContext),
		State:         grantStateToRPC(grant.State),
		RevokedAt:     timestamppb.Now(),
		LocalAuditRef: auditRef,
	}, nil
}

func (s *RPCServer) PrepareWriteback(ctx context.Context, request *localaccessv1.PrepareWritebackRequest) (*localaccessv1.PrepareWritebackResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	entries := make([]ChangeSetEntry, 0, len(request.GetEntries()))
	for _, entry := range request.GetEntries() {
		operation, err := writebackOperationFromRPC(entry.GetOperation())
		if err != nil {
			return nil, err
		}
		entries = append(entries, ChangeSetEntry{
			LogicalPath:        entry.GetLogicalPath(),
			Operation:          operation,
			FromLogicalPath:    entry.GetFromLogicalPath(),
			ExpectedBeforeHash: entry.GetExpectedBeforeHash(),
			Content:            append([]byte(nil), entry.GetContent()...),
			MediaType:          entry.GetMediaType(),
		})
	}
	preview, err := s.service.PrepareWriteback(ctx, PrepareWritebackRequest{
		Context:         requestContext,
		OfficeID:        request.GetOfficeId(),
		IntentID:        request.GetIntentId(),
		GrantID:         request.GetGrantId(),
		BaseRevision:    request.GetBaseRevision(),
		ChangeSetHash:   request.GetChangeSetHash(),
		Entries:         entries,
		OperationTicket: request.GetOperationTicket(),
	})
	if err != nil {
		return nil, rpcError(err)
	}
	response := &localaccessv1.PrepareWritebackResponse{
		Meta:          s.responseMeta(requestContext),
		PreviewId:     preview.PreviewID,
		PreviewDigest: preview.PreviewDigest,
		Version:       preview.Version,
		Counts:        countsToRPC(preview.Counts),
		OperationId:   preview.OperationID,
	}
	for _, entry := range preview.Entries {
		response.FirstPage = append(response.FirstPage, previewEntryToRPC(entry))
	}
	return response, nil
}

func (s *RPCServer) GetWritebackPreview(ctx context.Context, request *localaccessv1.GetWritebackPreviewRequest) (*localaccessv1.GetWritebackPreviewResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	offset := 0
	if request.GetCursor() != "" {
		offset, err = strconv.Atoi(request.GetCursor())
		if err != nil || offset < 0 {
			return nil, status.Error(codes.InvalidArgument, "preview cursor is invalid")
		}
	}
	pageSize := int(request.GetPageSize())
	if pageSize == 0 {
		pageSize = 50
	}
	if pageSize > 200 {
		pageSize = 200
	}
	entries, next, err := s.service.GetWritebackPreview(ctx, requestContext, request.GetPreviewId(), offset, pageSize)
	if err != nil {
		return nil, rpcError(err)
	}
	response := &localaccessv1.GetWritebackPreviewResponse{Meta: s.responseMeta(requestContext)}
	for _, entry := range entries {
		response.Entries = append(response.Entries, previewEntryToRPC(entry))
	}
	if next != nil {
		nextValue := strconv.Itoa(*next)
		response.NextCursor = &nextValue
	}
	return response, nil
}

func (s *RPCServer) ApplyWriteback(ctx context.Context, request *localaccessv1.ApplyWritebackRequest) (*localaccessv1.ApplyWritebackResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	result, err := s.service.ApplyWriteback(ctx, ApplyWritebackRequest{
		Context:        requestContext,
		OfficeID:       request.GetOfficeId(),
		IntentID:       request.GetIntentId(),
		GrantID:        request.GetGrantId(),
		PreviewID:      request.GetPreviewId(),
		PreviewVersion: request.GetPreviewVersion(),
		ApplyTicket:    request.GetApplyTicket(),
		OperationID:    request.GetOperationId(),
	})
	if err != nil {
		return nil, rpcError(err)
	}
	return &localaccessv1.ApplyWritebackResponse{
		Meta:          s.responseMeta(requestContext),
		Result:        writebackResultToRPC(result.Result),
		ResultDigest:  result.ResultDigest,
		SafeSummary:   result.SafeSummary,
		LocalAuditRef: result.LocalAuditRef,
	}, nil
}

func (s *RPCServer) CancelLocalOperation(ctx context.Context, request *localaccessv1.CancelLocalOperationRequest) (*localaccessv1.CancelLocalOperationResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	state, err := s.service.CancelLocalOperation(ctx, requestContext, request.GetOperationId())
	if err != nil {
		return nil, rpcError(err)
	}
	return &localaccessv1.CancelLocalOperationResponse{
		Meta:  s.responseMeta(requestContext),
		State: localOperationStateToRPC(state),
	}, nil
}

func (s *RPCServer) GetLocalAuditSummary(ctx context.Context, request *localaccessv1.GetLocalAuditSummaryRequest) (*localaccessv1.GetLocalAuditSummaryResponse, error) {
	requestContext, err := s.requestContext(request.GetMeta(), "")
	if err != nil {
		return nil, err
	}
	rows, err := s.service.GetLocalAuditSummary(ctx, requestContext, AuditFilter{
		OfficeID:      request.GetOfficeId(),
		WorkContextID: request.GetWorkContextId(),
		GrantID:       request.GetGrantId(),
		IntentID:      request.GetIntentId(),
	})
	if err != nil {
		return nil, rpcError(err)
	}
	offset := 0
	if request.GetCursor() != "" {
		offset, err = strconv.Atoi(request.GetCursor())
		if err != nil || offset < 0 {
			return nil, status.Error(codes.InvalidArgument, "audit cursor is invalid")
		}
	}
	pageSize := int(request.GetPageSize())
	if pageSize == 0 {
		pageSize = 50
	}
	if pageSize > 200 {
		pageSize = 200
	}
	if offset > len(rows) {
		offset = len(rows)
	}
	end := min(offset+pageSize, len(rows))
	response := &localaccessv1.GetLocalAuditSummaryResponse{Meta: s.responseMeta(requestContext)}
	for _, row := range rows[offset:end] {
		response.Rows = append(response.Rows, auditRowToRPC(row))
	}
	if end < len(rows) {
		next := strconv.Itoa(end)
		response.NextCursor = &next
	}
	return response, nil
}

func (s *RPCServer) requestContext(meta *localaccessv1.RequestMeta, userID string) (RequestContext, error) {
	if meta == nil {
		return RequestContext{}, status.Error(codes.Unauthenticated, "RPC metadata is required")
	}
	if meta.GetProtocolMajor() != s.protocolMajor {
		return RequestContext{}, status.Error(codes.FailedPrecondition, string(CodeProtocolMismatch))
	}
	traceID := meta.GetTraceId()
	if traceID == "" {
		traceID = uuid.NewString()
	}
	requestID := meta.GetRequestId()
	if requestID == "" {
		requestID = uuid.NewString()
	}
	return RequestContext{
		IPCTicket: meta.GetIpcSessionTicket(),
		TraceID:   traceID,
		RequestID: requestID,
		UserID:    userID,
	}, nil
}

func (s *RPCServer) responseMeta(request RequestContext) *localaccessv1.ResponseMeta {
	return &localaccessv1.ResponseMeta{
		ProtocolMajor: s.protocolMajor,
		ProtocolMinor: s.protocolMinor,
		TraceId:       request.TraceID,
		RequestId:     request.RequestID,
	}
}

func rpcError(err error) error {
	var domainErr *DomainError
	if !errors.As(err, &domainErr) {
		return status.Error(codes.Internal, "local operation failed")
	}
	code := codes.Internal
	switch domainErr.Code {
	case CodeClientUntrusted:
		code = codes.Unauthenticated
	case CodeProtocolMismatch, CodeGrantInactive:
		code = codes.FailedPrecondition
	case CodeTicketDenied, CodeOperationDenied:
		code = codes.PermissionDenied
	case CodeTicketExpired:
		code = codes.DeadlineExceeded
	case CodeGrantNotFound, CodeOperationNotFound:
		code = codes.NotFound
	case CodeBaselineConflict:
		code = codes.Aborted
	case CodeResultUnknown:
		code = codes.Unknown
	case CodeInvalidArgument, CodeSelectionExpired, CodePathOutsideGrant:
		code = codes.InvalidArgument
	case CodeSelectionCancelled:
		code = codes.Canceled
	}
	return status.Error(code, string(domainErr.Code)+": "+domainErr.Message)
}

func requiredTimestamp(value *timestamppb.Timestamp, field string) (time.Time, error) {
	if value == nil || !value.IsValid() {
		return time.Time{}, status.Error(codes.InvalidArgument, field+" is invalid")
	}
	return value.AsTime(), nil
}

func grantToRPC(grant FolderGrantSummary) *localaccessv1.FolderGrantSummary {
	operations := make([]localaccessv1.FolderOperation, 0, len(grant.Operations))
	for _, operation := range grant.Operations {
		operations = append(operations, folderOperationToRPC(operation))
	}
	return &localaccessv1.FolderGrantSummary{
		GrantId:       grant.GrantID,
		OfficeId:      grant.OfficeID,
		WorkContextId: grant.WorkContextID,
		HostId:        grant.HostID,
		LogicalRoot:   grant.LogicalRoot,
		Operations:    operations,
		ExpiresAt:     timestamppb.New(grant.ExpiresAt),
		State:         grantStateToRPC(grant.State),
		LocalDigest:   grant.LocalDigest,
		Version:       grant.Version,
	}
}

func countsToRPC(counts WritebackCounts) *localaccessv1.WritebackCounts {
	return &localaccessv1.WritebackCounts{
		Created:  counts.Created,
		Modified: counts.Modified,
		Moved:    counts.Moved,
		Deleted:  counts.Deleted,
	}
}

func previewEntryToRPC(entry WritebackPreviewEntry) *localaccessv1.WritebackPreviewEntry {
	result := &localaccessv1.WritebackPreviewEntry{
		LogicalPath: entry.LogicalPath,
		Operation:   writebackOperationToRPC(entry.Operation),
		MediaType:   entry.MediaType,
		Size:        entry.Size,
	}
	if entry.FromLogicalPath != "" {
		result.FromLogicalPath = &entry.FromLogicalPath
	}
	if entry.BeforeHash != "" {
		result.BeforeHash = &entry.BeforeHash
	}
	if entry.AfterHash != "" {
		result.AfterHash = &entry.AfterHash
	}
	if entry.TextDiff != "" {
		result.TextDiff = &entry.TextDiff
	}
	if entry.DiffRef != "" {
		result.DiffRef = &entry.DiffRef
	}
	return result
}

func auditRowToRPC(row AuditRow) *localaccessv1.LocalAuditRow {
	result := &localaccessv1.LocalAuditRow{
		AuditId:     row.AuditID,
		TraceId:     row.TraceID,
		Action:      row.Action,
		Result:      row.Result,
		OfficeId:    row.OfficeID,
		SafeSummary: row.SafeSummary,
		OccurredAt:  timestamppb.New(row.OccurredAt),
	}
	if row.WorkContextID != "" {
		result.WorkContextId = &row.WorkContextID
	}
	if row.GrantID != "" {
		result.GrantId = &row.GrantID
	}
	if row.IntentID != "" {
		result.IntentId = &row.IntentID
	}
	return result
}

func rpcPlatform(value Platform) localaccessv1.Platform {
	if value == PlatformWindows {
		return localaccessv1.Platform_PLATFORM_WINDOWS
	}
	return localaccessv1.Platform_PLATFORM_MACOS
}

func rpcSignatureState(value SignatureState) localaccessv1.SignatureState {
	switch value {
	case SignatureVerified:
		return localaccessv1.SignatureState_SIGNATURE_STATE_VERIFIED
	case SignatureRejected:
		return localaccessv1.SignatureState_SIGNATURE_STATE_REJECTED
	default:
		return localaccessv1.SignatureState_SIGNATURE_STATE_UNVERIFIED
	}
}

func rpcHostHealth(value HostHealth) localaccessv1.HostHealth {
	switch value {
	case HostHealthy:
		return localaccessv1.HostHealth_HOST_HEALTH_HEALTHY
	case HostDegraded:
		return localaccessv1.HostHealth_HOST_HEALTH_DEGRADED
	default:
		return localaccessv1.HostHealth_HOST_HEALTH_OFFLINE
	}
}

func folderOperationFromRPC(value localaccessv1.FolderOperation) (FolderOperation, error) {
	switch value {
	case localaccessv1.FolderOperation_FOLDER_OPERATION_READ:
		return OperationRead, nil
	case localaccessv1.FolderOperation_FOLDER_OPERATION_MODIFY:
		return OperationModify, nil
	case localaccessv1.FolderOperation_FOLDER_OPERATION_CREATE:
		return OperationCreate, nil
	case localaccessv1.FolderOperation_FOLDER_OPERATION_MOVE:
		return OperationMove, nil
	case localaccessv1.FolderOperation_FOLDER_OPERATION_DELETE:
		return OperationDelete, nil
	default:
		return "", status.Error(codes.InvalidArgument, "folder operation is invalid")
	}
}

func folderOperationToRPC(value FolderOperation) localaccessv1.FolderOperation {
	switch value {
	case OperationRead:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_READ
	case OperationModify:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_MODIFY
	case OperationCreate:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_CREATE
	case OperationMove:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_MOVE
	case OperationDelete:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_DELETE
	default:
		return localaccessv1.FolderOperation_FOLDER_OPERATION_UNSPECIFIED
	}
}

func grantStateFromRPC(value localaccessv1.FolderGrantState) (FolderGrantState, error) {
	switch value {
	case localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_PENDING:
		return GrantPending, nil
	case localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_ACTIVE:
		return GrantActive, nil
	case localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_REVOKED:
		return GrantRevoked, nil
	case localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_EXPIRED:
		return GrantExpired, nil
	case localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_INVALID:
		return GrantInvalid, nil
	default:
		return "", status.Error(codes.InvalidArgument, "folder grant state is invalid")
	}
}

func grantStateToRPC(value FolderGrantState) localaccessv1.FolderGrantState {
	switch value {
	case GrantPending:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_PENDING
	case GrantActive:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_ACTIVE
	case GrantRevoked:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_REVOKED
	case GrantExpired:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_EXPIRED
	case GrantInvalid:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_INVALID
	default:
		return localaccessv1.FolderGrantState_FOLDER_GRANT_STATE_UNSPECIFIED
	}
}

func writebackOperationFromRPC(value localaccessv1.WritebackOperation) (WritebackOperation, error) {
	switch value {
	case localaccessv1.WritebackOperation_WRITEBACK_OPERATION_CREATE:
		return WritebackCreate, nil
	case localaccessv1.WritebackOperation_WRITEBACK_OPERATION_MODIFY:
		return WritebackModify, nil
	case localaccessv1.WritebackOperation_WRITEBACK_OPERATION_MOVE:
		return WritebackMove, nil
	case localaccessv1.WritebackOperation_WRITEBACK_OPERATION_DELETE:
		return WritebackDelete, nil
	default:
		return "", status.Error(codes.InvalidArgument, "writeback operation is invalid")
	}
}

func writebackOperationToRPC(value WritebackOperation) localaccessv1.WritebackOperation {
	switch value {
	case WritebackCreate:
		return localaccessv1.WritebackOperation_WRITEBACK_OPERATION_CREATE
	case WritebackModify:
		return localaccessv1.WritebackOperation_WRITEBACK_OPERATION_MODIFY
	case WritebackMove:
		return localaccessv1.WritebackOperation_WRITEBACK_OPERATION_MOVE
	case WritebackDelete:
		return localaccessv1.WritebackOperation_WRITEBACK_OPERATION_DELETE
	default:
		return localaccessv1.WritebackOperation_WRITEBACK_OPERATION_UNSPECIFIED
	}
}

func writebackResultToRPC(value WritebackResult) localaccessv1.WritebackResult {
	switch value {
	case WritebackSucceeded:
		return localaccessv1.WritebackResult_WRITEBACK_RESULT_SUCCEEDED
	case WritebackConflict:
		return localaccessv1.WritebackResult_WRITEBACK_RESULT_CONFLICT
	case WritebackFailed:
		return localaccessv1.WritebackResult_WRITEBACK_RESULT_FAILED
	case WritebackUnknown:
		return localaccessv1.WritebackResult_WRITEBACK_RESULT_UNKNOWN
	default:
		return localaccessv1.WritebackResult_WRITEBACK_RESULT_UNSPECIFIED
	}
}

func localOperationStateToRPC(value LocalOperationState) localaccessv1.LocalOperationState {
	switch value {
	case LocalOperationPending:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_PENDING
	case LocalOperationRunning:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_RUNNING
	case LocalOperationSucceeded:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_SUCCEEDED
	case LocalOperationConflict:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_CONFLICT
	case LocalOperationFailed:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_FAILED
	case LocalOperationCancelled:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_CANCELLED
	case LocalOperationUnknown:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_UNKNOWN
	default:
		return localaccessv1.LocalOperationState_LOCAL_OPERATION_STATE_UNSPECIFIED
	}
}
