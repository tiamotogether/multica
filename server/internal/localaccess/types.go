package localaccess

import "time"

type Platform string

const (
	PlatformMacOS   Platform = "macos"
	PlatformWindows Platform = "windows"
)

type SignatureState string

const (
	SignatureVerified   SignatureState = "verified"
	SignatureUnverified SignatureState = "unverified"
	SignatureRejected   SignatureState = "rejected"
)

type HostHealth string

const (
	HostHealthy  HostHealth = "healthy"
	HostDegraded HostHealth = "degraded"
	HostOffline  HostHealth = "offline"
)

type FolderOperation string

const (
	OperationRead   FolderOperation = "read"
	OperationModify FolderOperation = "modify"
	OperationCreate FolderOperation = "create"
	OperationMove   FolderOperation = "move"
	OperationDelete FolderOperation = "delete"
)

type FolderGrantState string

const (
	GrantPending FolderGrantState = "pending"
	GrantActive  FolderGrantState = "active"
	GrantRevoked FolderGrantState = "revoked"
	GrantExpired FolderGrantState = "expired"
	GrantInvalid FolderGrantState = "invalid"
)

type WritebackOperation string

const (
	WritebackCreate WritebackOperation = "create"
	WritebackModify WritebackOperation = "modify"
	WritebackMove   WritebackOperation = "move"
	WritebackDelete WritebackOperation = "delete"
)

type WritebackResult string

const (
	WritebackSucceeded WritebackResult = "succeeded"
	WritebackConflict  WritebackResult = "conflict"
	WritebackFailed    WritebackResult = "failed"
	WritebackUnknown   WritebackResult = "unknown"
)

type LocalOperationState string

const (
	LocalOperationPending   LocalOperationState = "pending"
	LocalOperationRunning   LocalOperationState = "running"
	LocalOperationSucceeded LocalOperationState = "succeeded"
	LocalOperationConflict  LocalOperationState = "conflict"
	LocalOperationFailed    LocalOperationState = "failed"
	LocalOperationCancelled LocalOperationState = "cancelled"
	LocalOperationUnknown   LocalOperationState = "unknown"
)

type HostStatus struct {
	HostID         string
	Platform       Platform
	ServiceVersion string
	ProtocolMajor  uint32
	ProtocolMinor  uint32
	Capabilities   []string
	SignatureState SignatureState
	Health         HostHealth
	LastAuditAt    *time.Time
}

type FolderSelection struct {
	RootPath    string
	DisplayName string
	VolumeKind  string
}

type SelectionSummary struct {
	SelectionToken  string
	DisplayName     string
	LogicalRootHint string
	VolumeKind      string
	ExpiresAt       time.Time
	Cancelled       bool
}

type FolderGrantSummary struct {
	GrantID       string
	OfficeID      string
	WorkContextID string
	HostID        string
	LogicalRoot   string
	Operations    []FolderOperation
	ExpiresAt     time.Time
	State         FolderGrantState
	LocalDigest   string
	Version       uint64
}

type ChangeSetEntry struct {
	LogicalPath        string
	Operation          WritebackOperation
	FromLogicalPath    string
	ExpectedBeforeHash string
	Content            []byte
	MediaType          string
}

type WritebackCounts struct {
	Created  uint32
	Modified uint32
	Moved    uint32
	Deleted  uint32
}

type WritebackPreviewEntry struct {
	LogicalPath     string
	Operation       WritebackOperation
	FromLogicalPath string
	BeforeHash      string
	AfterHash       string
	MediaType       string
	Size            int64
	TextDiff        string
	DiffRef         string
}

type WritebackPreview struct {
	PreviewID     string
	PreviewDigest string
	Version       uint64
	Counts        WritebackCounts
	Entries       []WritebackPreviewEntry
	OperationID   string
}

type WritebackApplyResult struct {
	Result        WritebackResult
	ResultDigest  string
	SafeSummary   string
	LocalAuditRef string
}

type AuditRow struct {
	AuditID       string
	TraceID       string
	Action        string
	Result        string
	OfficeID      string
	WorkContextID string
	GrantID       string
	IntentID      string
	SafeSummary   string
	OccurredAt    time.Time
}

type AuditFilter struct {
	OfficeID      string
	WorkContextID string
	GrantID       string
	IntentID      string
}

type TicketAction string

const (
	TicketSelectFolder     TicketAction = "select_folder"
	TicketCreateGrant      TicketAction = "create_folder_grant"
	TicketPrepareWriteback TicketAction = "prepare_writeback"
	TicketApplyWriteback   TicketAction = "apply_writeback"
)

type TicketExpectation struct {
	Action        TicketAction
	OfficeID      string
	UserID        string
	HostID        string
	WorkContextID string
	GrantID       string
	IntentID      string
}

type TicketClaims struct {
	TicketExpectation
	Nonce     string
	ExpiresAt time.Time
}

type RequestContext struct {
	IPCTicket string
	TraceID   string
	RequestID string
	UserID    string
}
