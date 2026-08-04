package localaccess

import (
	"context"
	"net"
	"strings"
	"testing"
	"time"

	localaccessv1 "github.com/multica-ai/multica/server/internal/localaccess/rpc/v1"
	"google.golang.org/grpc"
	"google.golang.org/grpc/codes"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/status"
	"google.golang.org/grpc/test/bufconn"
	"google.golang.org/protobuf/types/known/timestamppb"
)

func TestRPCServerEnforcesProtocolIdentityAndTicketReplay(t *testing.T) {
	fixture := newServiceFixture(t, defaultTestPolicy())
	rpcServer, err := NewRPCServer(fixture.service, 1, 0)
	if err != nil {
		t.Fatalf("NewRPCServer() error = %v", err)
	}
	listener := bufconn.Listen(1024 * 1024)
	grpcServer := grpc.NewServer()
	localaccessv1.RegisterLocalAccessServer(grpcServer, rpcServer)
	serveDone := make(chan error, 1)
	go func() {
		serveDone <- grpcServer.Serve(listener)
	}()
	t.Cleanup(func() {
		grpcServer.Stop()
		if err := <-serveDone; err != nil && !strings.Contains(err.Error(), "closed") {
			t.Errorf("gRPC server stopped with error: %v", err)
		}
	})

	connection, err := grpc.NewClient(
		"passthrough:///local-access",
		grpc.WithTransportCredentials(insecure.NewCredentials()),
		grpc.WithContextDialer(func(context.Context, string) (net.Conn, error) {
			return listener.Dial()
		}),
	)
	if err != nil {
		t.Fatalf("grpc.NewClient() error = %v", err)
	}
	t.Cleanup(func() {
		if err := connection.Close(); err != nil {
			t.Errorf("connection.Close() error = %v", err)
		}
	})
	client := localaccessv1.NewLocalAccessClient(connection)

	meta := &localaccessv1.RequestMeta{
		ProtocolMajor:    1,
		ProtocolMinor:    0,
		IpcSessionTicket: fixture.request.IPCTicket,
		TraceId:          fixture.request.TraceID,
		RequestId:        fixture.request.RequestID,
	}
	host, err := client.GetHostStatus(context.Background(), &localaccessv1.GetHostStatusRequest{Meta: meta})
	if err != nil {
		t.Fatalf("GetHostStatus() error = %v", err)
	}
	if host.GetHostId() != "host-1" || host.GetSignatureState() != localaccessv1.SignatureState_SIGNATURE_STATE_VERIFIED {
		t.Fatalf("GetHostStatus() = %+v", host)
	}
	if host.GetMeta().GetTraceId() != fixture.request.TraceID {
		t.Fatalf("response trace ID = %q", host.GetMeta().GetTraceId())
	}

	_, err = client.GetHostStatus(context.Background(), &localaccessv1.GetHostStatusRequest{Meta: &localaccessv1.RequestMeta{
		ProtocolMajor:    2,
		IpcSessionTicket: fixture.request.IPCTicket,
	}})
	if status.Code(err) != codes.FailedPrecondition {
		t.Fatalf("protocol mismatch code = %v, want %v", status.Code(err), codes.FailedPrecondition)
	}
	_, err = client.GetHostStatus(context.Background(), &localaccessv1.GetHostStatusRequest{Meta: &localaccessv1.RequestMeta{
		ProtocolMajor:    1,
		IpcSessionTicket: "untrusted-session",
	}})
	if status.Code(err) != codes.Unauthenticated {
		t.Fatalf("untrusted session code = %v, want %v", status.Code(err), codes.Unauthenticated)
	}

	fixture.issueTicket("select-rpc-ticket", TicketExpectation{
		Action:        TicketSelectFolder,
		OfficeID:      fixture.officeID,
		UserID:        fixture.request.UserID,
		HostID:        "host-1",
		WorkContextID: fixture.workContextID,
	}, 1)
	selectRequest := &localaccessv1.SelectFolderRequest{
		Meta:                 meta,
		OfficeId:             fixture.officeID,
		WorkContextId:        fixture.workContextID,
		OperationTicket:      "select-rpc-ticket",
		ForegroundUserAction: true,
	}
	selection, err := client.SelectFolder(context.Background(), selectRequest)
	if err != nil {
		t.Fatalf("SelectFolder() error = %v", err)
	}
	if strings.Contains(selection.GetLogicalRootHint(), fixture.root) {
		t.Fatalf("selection response leaked absolute root: %+v", selection)
	}
	_, err = client.SelectFolder(context.Background(), selectRequest)
	if status.Code(err) != codes.PermissionDenied {
		t.Fatalf("replayed ticket code = %v, want %v", status.Code(err), codes.PermissionDenied)
	}

	fixture.issueTicket("grant-rpc-ticket", TicketExpectation{
		Action:        TicketCreateGrant,
		OfficeID:      fixture.officeID,
		UserID:        fixture.request.UserID,
		HostID:        "host-1",
		WorkContextID: fixture.workContextID,
	}, 1)
	grant, err := client.CreateFolderGrant(context.Background(), &localaccessv1.CreateFolderGrantRequest{
		Meta:            meta,
		SelectionToken:  selection.GetSelectionToken(),
		OfficeId:        fixture.officeID,
		WorkContextId:   fixture.workContextID,
		UserId:          fixture.request.UserID,
		Operations:      []localaccessv1.FolderOperation{localaccessv1.FolderOperation_FOLDER_OPERATION_READ},
		ExpiresAt:       timestamppb.New(fixture.clockValue.Add(time.Hour)),
		OperationTicket: "grant-rpc-ticket",
	})
	if err != nil {
		t.Fatalf("CreateFolderGrant() error = %v", err)
	}
	if strings.Contains(grant.GetGrant().GetLogicalRoot(), fixture.root) || strings.Contains(grant.GetGrant().GetLocalDigest(), fixture.root) {
		t.Fatalf("grant response leaked absolute root: %+v", grant.GetGrant())
	}
}
