//go:build !darwin && !windows

package transport

import (
	"fmt"
	"net"
)

func DefaultEndpoint() (string, error) {
	return "", fmt.Errorf("local access is supported only on macOS and Windows")
}

func Listen(string) (net.Listener, error) {
	return nil, fmt.Errorf("local access is supported only on macOS and Windows; TCP fallback is forbidden")
}
