//go:build darwin

package transport

import (
	"fmt"
	"net"
	"os"
	"path/filepath"
	"time"
)

func DefaultEndpoint() (string, error) {
	configDirectory, err := os.UserConfigDir()
	if err != nil {
		return "", fmt.Errorf("resolve user config directory: %w", err)
	}
	return filepath.Join(configDirectory, "GAEA AI Neo Station", "local-access-v1.sock"), nil
}

func Listen(endpoint string) (net.Listener, error) {
	if endpoint == "" || !filepath.IsAbs(endpoint) {
		return nil, fmt.Errorf("local access socket endpoint must be absolute")
	}
	parent := filepath.Dir(endpoint)
	if err := os.MkdirAll(parent, 0o700); err != nil {
		return nil, fmt.Errorf("create local access socket directory: %w", err)
	}
	parentInfo, err := os.Lstat(parent)
	if err != nil {
		return nil, fmt.Errorf("inspect local access socket directory: %w", err)
	}
	if !parentInfo.IsDir() || parentInfo.Mode()&os.ModeSymlink != 0 {
		return nil, fmt.Errorf("local access socket directory must not be a symlink")
	}
	if err := os.Chmod(parent, 0o700); err != nil {
		return nil, fmt.Errorf("protect local access socket directory: %w", err)
	}
	if info, err := os.Lstat(endpoint); err == nil {
		if info.Mode()&os.ModeSocket == 0 {
			return nil, fmt.Errorf("local access endpoint exists and is not a socket")
		}
		connection, dialErr := net.DialTimeout("unix", endpoint, 250*time.Millisecond)
		if dialErr == nil {
			_ = connection.Close()
			return nil, fmt.Errorf("local access endpoint is already accepting connections")
		}
		if err := os.Remove(endpoint); err != nil {
			return nil, fmt.Errorf("remove stale local access socket: %w", err)
		}
	} else if !os.IsNotExist(err) {
		return nil, fmt.Errorf("inspect local access endpoint: %w", err)
	}
	listener, err := net.Listen("unix", endpoint)
	if err != nil {
		return nil, fmt.Errorf("listen on local access socket: %w", err)
	}
	if err := os.Chmod(endpoint, 0o600); err != nil {
		_ = listener.Close()
		return nil, fmt.Errorf("protect local access socket: %w", err)
	}
	return listener, nil
}
