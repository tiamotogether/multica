//go:build windows

package transport

import (
	"fmt"
	"net"
	"os/user"
	"strings"

	"github.com/Microsoft/go-winio"
)

func DefaultEndpoint() (string, error) {
	current, err := user.Current()
	if err != nil {
		return "", fmt.Errorf("resolve current Windows user: %w", err)
	}
	sid := strings.NewReplacer("-", "_", "\\", "_", "/", "_").Replace(current.Uid)
	return `\\.\pipe\gaea-neo-station-local-access-v1-` + sid, nil
}

func Listen(endpoint string) (net.Listener, error) {
	if !strings.HasPrefix(endpoint, `\\.\pipe\`) {
		return nil, fmt.Errorf("local access endpoint must be a Windows named pipe")
	}
	current, err := user.Current()
	if err != nil {
		return nil, fmt.Errorf("resolve current Windows user: %w", err)
	}
	securityDescriptor := "D:P(A;;GA;;;" + current.Uid + ")"
	listener, err := winio.ListenPipe(endpoint, &winio.PipeConfig{
		SecurityDescriptor: securityDescriptor,
		MessageMode:        true,
		InputBufferSize:    64 * 1024,
		OutputBufferSize:   64 * 1024,
	})
	if err != nil {
		return nil, fmt.Errorf("listen on current-user named pipe: %w", err)
	}
	return listener, nil
}
