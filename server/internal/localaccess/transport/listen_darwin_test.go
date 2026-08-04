//go:build darwin

package transport

import (
	"os"
	"path/filepath"
	"testing"
)

func TestListenUsesCurrentUserOnlySocketPermissions(t *testing.T) {
	endpoint := filepath.Join(shortTempDir(t), "local-access.sock")
	listener, err := Listen(endpoint)
	if err != nil {
		t.Fatalf("Listen() error = %v", err)
	}
	defer listener.Close()
	info, err := os.Stat(endpoint)
	if err != nil {
		t.Fatalf("Stat() error = %v", err)
	}
	if permissions := info.Mode().Perm(); permissions != 0o600 {
		t.Fatalf("socket permissions = %o, want 600", permissions)
	}
}

func TestListenRejectsNonSocketEndpoint(t *testing.T) {
	endpoint := filepath.Join(shortTempDir(t), "local-access.sock")
	if err := os.WriteFile(endpoint, []byte("do not replace"), 0o600); err != nil {
		t.Fatal(err)
	}
	if _, err := Listen(endpoint); err == nil {
		t.Fatal("Listen() succeeded for a non-socket endpoint")
	}
}

func TestListenDoesNotReplaceAnActiveSocket(t *testing.T) {
	endpoint := filepath.Join(shortTempDir(t), "local-access.sock")
	listener, err := Listen(endpoint)
	if err != nil {
		t.Fatalf("first Listen() error = %v", err)
	}
	defer listener.Close()
	if _, err := Listen(endpoint); err == nil {
		t.Fatal("second Listen() replaced an active socket")
	}
}

func TestListenRejectsSymlinkedSocketDirectory(t *testing.T) {
	root := shortTempDir(t)
	realDirectory := filepath.Join(root, "real")
	if err := os.Mkdir(realDirectory, 0o700); err != nil {
		t.Fatal(err)
	}
	linkedDirectory := filepath.Join(root, "linked")
	if err := os.Symlink(realDirectory, linkedDirectory); err != nil {
		t.Fatal(err)
	}
	if _, err := Listen(filepath.Join(linkedDirectory, "local-access.sock")); err == nil {
		t.Fatal("Listen() accepted a symlinked socket directory")
	}
}

func shortTempDir(t *testing.T) string {
	t.Helper()
	directory, err := os.MkdirTemp("/tmp", "gaea-local-access-")
	if err != nil {
		t.Fatal(err)
	}
	t.Cleanup(func() { _ = os.RemoveAll(directory) })
	return directory
}
