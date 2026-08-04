package transport

import (
	"context"
	"errors"
	"net"

	"google.golang.org/grpc"
)

type RegisterServices func(server *grpc.Server)

func Serve(ctx context.Context, listener net.Listener, register RegisterServices, options ...grpc.ServerOption) error {
	if listener == nil || register == nil {
		return errors.New("local access listener and service registration are required")
	}
	server := grpc.NewServer(options...)
	register(server)
	stopped := make(chan struct{})
	go func() {
		select {
		case <-ctx.Done():
			server.GracefulStop()
		case <-stopped:
		}
	}()
	err := server.Serve(listener)
	close(stopped)
	if errors.Is(err, grpc.ErrServerStopped) || ctx.Err() != nil {
		return nil
	}
	return err
}
