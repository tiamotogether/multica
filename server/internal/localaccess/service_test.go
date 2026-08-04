package localaccess

import (
	"context"
	"errors"
	"os"
	"path/filepath"
	"runtime"
	"strings"
	"testing"
	"time"
)

type serviceFixture struct {
	t             *testing.T
	service       *Service
	root          string
	clockValue    time.Time
	identity      *MemoryIdentityVerifier
	tickets       *MemoryTicketVerifier
	audit         *MemoryAuditSink
	request       RequestContext
	officeID      string
	workContextID string
}

func newServiceFixture(t *testing.T, policy Policy) *serviceFixture {
	t.Helper()
	fixture := &serviceFixture{
		t:             t,
		root:          t.TempDir(),
		clockValue:    time.Date(2026, 8, 4, 8, 0, 0, 0, time.UTC),
		request:       RequestContext{IPCTicket: "ipc-session", TraceID: "trace-1", RequestID: "request-1", UserID: "user-1"},
		officeID:      "office-a",
		workContextID: "work-1",
	}
	clock := func() time.Time { return fixture.clockValue }
	fixture.identity = NewMemoryIdentityVerifier(clock)
	fixture.identity.Add(fixture.request.IPCTicket, ClientIdentity{
		UserID:         fixture.request.UserID,
		SignatureState: SignatureVerified,
		ExpiresAt:      fixture.clockValue.Add(7 * 24 * time.Hour),
	})
	fixture.tickets = NewMemoryTicketVerifier(clock)
	fixture.audit = NewMemoryAuditSink()
	service, err := NewService(Config{
		HostID:           "host-1",
		Platform:         PlatformMacOS,
		ServiceVersion:   "0.1.0",
		ProtocolMajor:    1,
		ProtocolMinor:    0,
		DigestKey:        []byte("0123456789abcdef0123456789abcdef"),
		Policy:           policy,
		Clock:            clock,
		IdentityVerifier: fixture.identity,
		TicketVerifier:   fixture.tickets,
		Selector: NewQueuedFolderSelector(FolderSelection{
			RootPath:    fixture.root,
			DisplayName: "Workspace",
			VolumeKind:  "fixed",
		}),
		Audit: fixture.audit,
	})
	if err != nil {
		t.Fatalf("NewService() error = %v", err)
	}
	fixture.service = service
	return fixture
}

func defaultTestPolicy() Policy {
	return Policy{
		SelectionTTL:        5 * time.Minute,
		MaximumGrantTTL:     24 * time.Hour,
		MaximumFileBytes:    1024 * 1024,
		MaximumPreviewFiles: 100,
		AllowMove:           true,
		AllowDelete:         true,
	}
}

func (f *serviceFixture) issueTicket(token string, expectation TicketExpectation, uses uint32) {
	f.t.Helper()
	f.tickets.Issue(token, TicketClaims{
		TicketExpectation: expectation,
		Nonce:             token + "-nonce",
		ExpiresAt:         f.clockValue.Add(10 * time.Minute),
	}, uses)
}

func (f *serviceFixture) createGrant(operations ...FolderOperation) FolderGrantSummary {
	f.t.Helper()
	f.issueTicket("select-ticket", TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      f.officeID,
		UserID:        f.request.UserID,
		HostID:        "host-1",
		WorkContextID: f.workContextID,
	}, 1)
	selection, err := f.service.SelectFolder(context.Background(), SelectFolderRequest{
		Context:              f.request,
		OfficeID:             f.officeID,
		WorkContextID:        f.workContextID,
		OperationTicket:      "select-ticket",
		ForegroundUserAction: true,
	})
	if err != nil {
		f.t.Fatalf("SelectFolder() error = %v", err)
	}
	f.issueTicket("grant-ticket", TicketExpectation{
		Action:        TicketCreateGrant,
		OfficeID:      f.officeID,
		UserID:        f.request.UserID,
		HostID:        "host-1",
		WorkContextID: f.workContextID,
	}, 1)
	grant, err := f.service.CreateFolderGrant(context.Background(), CreateFolderGrantRequest{
		Context:         f.request,
		SelectionToken:  selection.SelectionToken,
		OfficeID:        f.officeID,
		WorkContextID:   f.workContextID,
		Operations:      operations,
		ExpiresAt:       f.clockValue.Add(time.Hour),
		OperationTicket: "grant-ticket",
	})
	if err != nil {
		f.t.Fatalf("CreateFolderGrant() error = %v", err)
	}
	return grant
}

func (f *serviceFixture) prepareModify(grant FolderGrantSummary, logicalPath, beforeHash string, content []byte) WritebackPreview {
	f.t.Helper()
	f.issueTicket("prepare-ticket", TicketExpectation{
		Action:   TicketPrepareWriteback,
		OfficeID: f.officeID,
		UserID:   f.request.UserID,
		HostID:   "host-1",
		GrantID:  grant.GrantID,
		IntentID: "intent-1",
	}, 1)
	preview, err := f.service.PrepareWriteback(context.Background(), PrepareWritebackRequest{
		Context:         f.request,
		OfficeID:        f.officeID,
		IntentID:        "intent-1",
		GrantID:         grant.GrantID,
		BaseRevision:    "revision-1",
		ChangeSetHash:   "change-set-1",
		OperationTicket: "prepare-ticket",
		Entries: []ChangeSetEntry{{
			LogicalPath:        logicalPath,
			Operation:          WritebackModify,
			ExpectedBeforeHash: beforeHash,
			Content:            content,
			MediaType:          "text/plain",
		}},
	})
	if err != nil {
		f.t.Fatalf("PrepareWriteback() error = %v", err)
	}
	return preview
}

func TestServiceRequiresExplicitPolicy(t *testing.T) {
	_, err := NewService(Config{
		HostID:           "host-1",
		ProtocolMajor:    1,
		DigestKey:        []byte("0123456789abcdef0123456789abcdef"),
		IdentityVerifier: NewMemoryIdentityVerifier(time.Now),
		TicketVerifier:   NewMemoryTicketVerifier(time.Now),
		Selector:         NewQueuedFolderSelector(),
		Audit:            NewMemoryAuditSink(),
	})
	requireDomainCode(t, err, CodeInvalidArgument)
}

func TestFolderSelectionRequiresForegroundAction(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	fixture.issueTicket("select-ticket", TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      fixture.officeID,
		UserID:        fixture.request.UserID,
		HostID:        "host-1",
		WorkContextID: fixture.workContextID,
	}, 1)
	_, err := fixture.service.SelectFolder(context.Background(), SelectFolderRequest{
		Context:              fixture.request,
		OfficeID:             fixture.officeID,
		WorkContextID:        fixture.workContextID,
		OperationTicket:      "select-ticket",
		ForegroundUserAction: false,
	})
	requireDomainCode(t, err, CodeOperationDenied)

	_, err = fixture.service.SelectFolder(context.Background(), SelectFolderRequest{
		Context:              fixture.request,
		OfficeID:             fixture.officeID,
		WorkContextID:        fixture.workContextID,
		OperationTicket:      "select-ticket",
		ForegroundUserAction: true,
	})
	if err != nil {
		t.Fatalf("foreground SelectFolder() error = %v", err)
	}
}

func TestTicketReplayAndScopeMismatchAreRejected(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	fixture.issueTicket("select-ticket", TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      fixture.officeID,
		UserID:        fixture.request.UserID,
		HostID:        "host-1",
		WorkContextID: fixture.workContextID,
	}, 1)
	request := SelectFolderRequest{
		Context:              fixture.request,
		OfficeID:             fixture.officeID,
		WorkContextID:        fixture.workContextID,
		OperationTicket:      "select-ticket",
		ForegroundUserAction: true,
	}
	if _, err := fixture.service.SelectFolder(context.Background(), request); err != nil {
		t.Fatalf("first SelectFolder() error = %v", err)
	}
	_, err := fixture.service.SelectFolder(context.Background(), request)
	requireDomainCode(t, err, CodeTicketDenied)

	fixture.issueTicket("wrong-office-ticket", TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      "office-b",
		UserID:        fixture.request.UserID,
		HostID:        "host-1",
		WorkContextID: fixture.workContextID,
	}, 1)
	request.OperationTicket = "wrong-office-ticket"
	_, err = fixture.service.SelectFolder(context.Background(), request)
	requireDomainCode(t, err, CodeTicketDenied)
}

func TestGrantSummaryAndAuditNeverExposeAbsolutePath(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	grant := fixture.createGrant(OperationRead, OperationModify)
	if strings.Contains(grant.LogicalRoot, fixture.root) || strings.Contains(grant.LocalDigest, fixture.root) {
		t.Fatalf("grant summary leaked root path: %+v", grant)
	}
	rows, err := fixture.service.GetLocalAuditSummary(context.Background(), fixture.request, AuditFilter{OfficeID: fixture.officeID})
	if err != nil {
		t.Fatalf("GetLocalAuditSummary() error = %v", err)
	}
	for _, row := range rows {
		if strings.Contains(row.SafeSummary, fixture.root) {
			t.Fatalf("audit row leaked root path: %+v", row)
		}
	}
	fixture.audit.Append(AuditRow{OfficeID: fixture.officeID, SafeSummary: "failed at " + fixture.root, OccurredAt: fixture.clockValue})
	rows = fixture.audit.List(AuditFilter{OfficeID: fixture.officeID})
	foundRedaction := false
	for _, row := range rows {
		if strings.Contains(row.SafeSummary, fixture.root) {
			t.Fatalf("audit sanitizer leaked path: %q", row.SafeSummary)
		}
		foundRedaction = foundRedaction || strings.Contains(row.SafeSummary, "[local-path-redacted]")
	}
	if !foundRedaction {
		t.Fatal("audit sanitizer did not emit a path redaction marker")
	}
}

func TestGrantIsOfficeScopedAndRevocationIsImmediate(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	grant := fixture.createGrant(OperationModify)
	otherOffice, err := fixture.service.ListFolderGrants(context.Background(), fixture.request, "office-b", "", nil)
	if err != nil {
		t.Fatalf("ListFolderGrants() error = %v", err)
	}
	if len(otherOffice) != 0 {
		t.Fatalf("cross-office grants = %v, want empty", otherOffice)
	}
	if _, _, err := fixture.service.RevokeFolderGrant(context.Background(), fixture.request, fixture.officeID, grant.GrantID, "user requested"); err != nil {
		t.Fatalf("RevokeFolderGrant() error = %v", err)
	}
	fixture.issueTicket("prepare-ticket", TicketExpectation{
		Action: TicketPrepareWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-1",
	}, 1)
	_, err = fixture.service.PrepareWriteback(context.Background(), PrepareWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		BaseRevision: "revision-1", ChangeSetHash: "change-1", OperationTicket: "prepare-ticket",
		Entries: []ChangeSetEntry{{LogicalPath: "file.txt", Operation: WritebackModify, ExpectedBeforeHash: hashBytes([]byte("old")), Content: []byte("new")}},
	})
	requireDomainCode(t, err, CodeGrantInactive)
}

func TestGrantExpiryIsEnforced(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	grant := fixture.createGrant(OperationRead)
	fixture.clockValue = grant.ExpiresAt.Add(time.Second)
	grants, err := fixture.service.ListFolderGrants(context.Background(), fixture.request, fixture.officeID, "", nil)
	if err != nil {
		t.Fatalf("ListFolderGrants() error = %v", err)
	}
	if len(grants) != 1 || grants[0].State != GrantExpired {
		t.Fatalf("grant state = %+v, want expired", grants)
	}
}

func TestPrepareRejectsTraversalAndSymlinkEscape(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	grant := fixture.createGrant(OperationCreate, OperationModify)
	fixture.issueTicket("traversal-ticket", TicketExpectation{
		Action: TicketPrepareWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-traversal",
	}, 1)
	_, err := fixture.service.PrepareWriteback(context.Background(), PrepareWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-traversal", GrantID: grant.GrantID,
		BaseRevision: "revision-1", ChangeSetHash: "change-1", OperationTicket: "traversal-ticket",
		Entries: []ChangeSetEntry{{LogicalPath: "../outside.txt", Operation: WritebackCreate, Content: []byte("blocked")}},
	})
	requireDomainCode(t, err, CodePathOutsideGrant)

	if runtime.GOOS == "windows" {
		t.Skip("symlink creation requires elevated privileges on some Windows builders")
	}
	outside := t.TempDir()
	if err := os.WriteFile(filepath.Join(outside, "secret.txt"), []byte("secret"), 0o600); err != nil {
		t.Fatal(err)
	}
	if err := os.Symlink(outside, filepath.Join(fixture.root, "link")); err != nil {
		t.Fatal(err)
	}
	fixture.issueTicket("symlink-ticket", TicketExpectation{
		Action: TicketPrepareWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-symlink",
	}, 1)
	_, err = fixture.service.PrepareWriteback(context.Background(), PrepareWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-symlink", GrantID: grant.GrantID,
		BaseRevision: "revision-1", ChangeSetHash: "change-2", OperationTicket: "symlink-ticket",
		Entries: []ChangeSetEntry{{LogicalPath: "link/secret.txt", Operation: WritebackModify, ExpectedBeforeHash: hashBytes([]byte("secret")), Content: []byte("stolen")}},
	})
	requireDomainCode(t, err, CodePathOutsideGrant)
}

func TestLogicalPathRejectsInternalJournalNamespace(t *testing.T) {
	err := validateLogicalPath(".GAEA-WRITEBACK/operation/backup")
	requireDomainCode(t, err, CodePathOutsideGrant)
}

func TestWritebackRejectsSymlinkedInternalJournal(t *testing.T) {
	if runtime.GOOS == "windows" {
		t.Skip("symlink creation requires elevated privileges on some Windows builders")
	}
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o600); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("new content"))
	outside := t.TempDir()
	if err := os.Symlink(outside, filepath.Join(fixture.root, ".gaea-writeback")); err != nil {
		t.Fatal(err)
	}
	fixture.issueTicket("apply-journal-ticket", TicketExpectation{
		Action: TicketApplyWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-1",
	}, 1)
	result, err := fixture.service.ApplyWriteback(context.Background(), ApplyWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		PreviewID: preview.PreviewID, PreviewVersion: preview.Version, ApplyTicket: "apply-journal-ticket", OperationID: preview.OperationID,
	})
	if err != nil {
		t.Fatalf("ApplyWriteback() error = %v", err)
	}
	if result.Result != WritebackFailed {
		t.Fatalf("ApplyWriteback() result = %q, want %q", result.Result, WritebackFailed)
	}
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if string(content) != "old content" {
		t.Fatalf("source content = %q, want unchanged", content)
	}
	outsideEntries, err := os.ReadDir(outside)
	if err != nil {
		t.Fatal(err)
	}
	if len(outsideEntries) != 0 {
		t.Fatalf("outside journal entries = %v, want empty", outsideEntries)
	}
}

func TestWritebackPreviewApplyAndIdempotentResult(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o640); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("new content"))
	if preview.Counts.Modified != 1 || len(preview.Entries) != 1 || preview.Entries[0].BeforeHash == "" || preview.Entries[0].AfterHash == "" {
		t.Fatalf("preview = %+v", preview)
	}
	fixture.issueTicket("apply-ticket", TicketExpectation{
		Action: TicketApplyWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-1",
	}, 1)
	request := ApplyWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		PreviewID: preview.PreviewID, PreviewVersion: preview.Version, ApplyTicket: "apply-ticket", OperationID: preview.OperationID,
	}
	result, err := fixture.service.ApplyWriteback(context.Background(), request)
	if err != nil {
		t.Fatalf("ApplyWriteback() error = %v", err)
	}
	if result.Result != WritebackSucceeded || result.LocalAuditRef == "" {
		t.Fatalf("result = %+v", result)
	}
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if string(content) != "new content" {
		t.Fatalf("content = %q, want new content", content)
	}

	request.ApplyTicket = "already-consumed"
	replayed, err := fixture.service.ApplyWriteback(context.Background(), request)
	if err != nil {
		t.Fatalf("idempotent ApplyWriteback() error = %v", err)
	}
	if replayed != result {
		t.Fatalf("replayed result = %+v, want %+v", replayed, result)
	}
}

func TestApplyDetectsBaselineConflictWithoutOverwrite(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o600); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("approved content"))
	if err := os.WriteFile(path, []byte("external edit"), 0o600); err != nil {
		t.Fatal(err)
	}
	fixture.issueTicket("apply-ticket", TicketExpectation{
		Action: TicketApplyWriteback, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", GrantID: grant.GrantID, IntentID: "intent-1",
	}, 1)
	result, err := fixture.service.ApplyWriteback(context.Background(), ApplyWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		PreviewID: preview.PreviewID, PreviewVersion: preview.Version, ApplyTicket: "apply-ticket", OperationID: preview.OperationID,
	})
	if err != nil {
		t.Fatalf("ApplyWriteback() error = %v", err)
	}
	if result.Result != WritebackConflict {
		t.Fatalf("result = %q, want conflict", result.Result)
	}
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if string(content) != "external edit" {
		t.Fatalf("content = %q, conflict overwrote external edit", content)
	}
}

func TestUnknownResultIsReturnedWithoutAutomaticReplay(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o600); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("new content"))
	expected := WritebackApplyResult{
		Result: WritebackUnknown, ResultDigest: "unknown-digest", SafeSummary: "manual verification required", LocalAuditRef: "audit-unknown",
	}
	fixture.service.mu.Lock()
	fixture.service.previews[preview.PreviewID].state = LocalOperationUnknown
	fixture.service.previews[preview.PreviewID].result = &expected
	fixture.service.mu.Unlock()

	result, err := fixture.service.ApplyWriteback(context.Background(), ApplyWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		PreviewID: preview.PreviewID, PreviewVersion: preview.Version, ApplyTicket: "must-not-be-used", OperationID: preview.OperationID,
	})
	if err != nil {
		t.Fatalf("ApplyWriteback() error = %v", err)
	}
	if result != expected {
		t.Fatalf("result = %+v, want %+v", result, expected)
	}
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if string(content) != "old content" {
		t.Fatalf("unknown result was replayed, content = %q", content)
	}
}

func TestPendingOperationCanBeCancelledButTerminalStateIsStable(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o600); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("new content"))
	state, err := fixture.service.CancelLocalOperation(context.Background(), fixture.request, preview.OperationID)
	if err != nil {
		t.Fatalf("CancelLocalOperation() error = %v", err)
	}
	if state != LocalOperationCancelled {
		t.Fatalf("state = %q, want cancelled", state)
	}
	state, err = fixture.service.CancelLocalOperation(context.Background(), fixture.request, preview.OperationID)
	if err != nil || state != LocalOperationCancelled {
		t.Fatalf("second cancellation = %q, %v", state, err)
	}
	_, err = fixture.service.ApplyWriteback(context.Background(), ApplyWritebackRequest{
		Context: fixture.request, OfficeID: fixture.officeID, IntentID: "intent-1", GrantID: grant.GrantID,
		PreviewID: preview.PreviewID, PreviewVersion: preview.Version, OperationID: preview.OperationID,
	})
	requireDomainCode(t, err, CodeOperationDenied)
	content, err := os.ReadFile(path)
	if err != nil {
		t.Fatal(err)
	}
	if string(content) != "old content" {
		t.Fatalf("cancelled writeback changed content to %q", content)
	}
}

func TestOperationCancellationIsBoundToTheDesktopUser(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	path := filepath.Join(fixture.root, "notes.txt")
	if err := os.WriteFile(path, []byte("old content"), 0o600); err != nil {
		t.Fatal(err)
	}
	grant := fixture.createGrant(OperationModify)
	preview := fixture.prepareModify(grant, "notes.txt", hashBytes([]byte("old content")), []byte("new content"))
	otherRequest := RequestContext{IPCTicket: "ipc-other", UserID: "user-2", TraceID: "trace-2", RequestID: "request-2"}
	fixture.identity.Add(otherRequest.IPCTicket, ClientIdentity{
		UserID:         otherRequest.UserID,
		SignatureState: SignatureVerified,
		ExpiresAt:      fixture.clockValue.Add(time.Hour),
	})
	_, err := fixture.service.CancelLocalOperation(context.Background(), otherRequest, preview.OperationID)
	requireDomainCode(t, err, CodeOperationNotFound)

	state, err := fixture.service.CancelLocalOperation(context.Background(), fixture.request, preview.OperationID)
	if err != nil || state != LocalOperationCancelled {
		t.Fatalf("owner cancellation = %q, %v", state, err)
	}
}

func TestHighRiskOperationsRemainDisabledWithoutPolicy(t *testing.T) {
	policy := defaultTestPolicy()
	policy.AllowMove = false
	policy.AllowDelete = false
	fixture := newServiceFixture(t, policy)
	fixture.issueTicket("select-ticket", TicketExpectation{
		Action: TicketSelectFolder, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", WorkContextID: fixture.workContextID,
	}, 1)
	selection, err := fixture.service.SelectFolder(context.Background(), SelectFolderRequest{
		Context: fixture.request, OfficeID: fixture.officeID, WorkContextID: fixture.workContextID, OperationTicket: "select-ticket", ForegroundUserAction: true,
	})
	if err != nil {
		t.Fatal(err)
	}
	fixture.issueTicket("grant-ticket", TicketExpectation{
		Action: TicketCreateGrant, OfficeID: fixture.officeID, UserID: fixture.request.UserID, HostID: "host-1", WorkContextID: fixture.workContextID,
	}, 1)
	_, err = fixture.service.CreateFolderGrant(context.Background(), CreateFolderGrantRequest{
		Context: fixture.request, SelectionToken: selection.SelectionToken, OfficeID: fixture.officeID, WorkContextID: fixture.workContextID,
		Operations: []FolderOperation{OperationRead, OperationDelete}, ExpiresAt: fixture.clockValue.Add(time.Hour), OperationTicket: "grant-ticket",
	})
	requireDomainCode(t, err, CodeOperationDenied)
}

func requireDomainCode(t *testing.T, err error, code ErrorCode) {
	t.Helper()
	var domainErr *DomainError
	if !errors.As(err, &domainErr) {
		t.Fatalf("error = %v, want DomainError %s", err, code)
	}
	if domainErr.Code != code {
		t.Fatalf("error code = %s, want %s", domainErr.Code, code)
	}
}
