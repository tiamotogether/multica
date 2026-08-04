package localaccess

import (
	"crypto/sha256"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"strings"
)

type rootIdentity struct {
	resolvedPath string
	info         os.FileInfo
}

func inspectRoot(rootPath string) (rootIdentity, error) {
	if strings.TrimSpace(rootPath) == "" {
		return rootIdentity{}, domainError(CodeInvalidArgument, "selected folder is empty")
	}
	absolute, err := filepath.Abs(rootPath)
	if err != nil {
		return rootIdentity{}, wrapDomainError(CodeInvalidArgument, "selected folder cannot be normalized", err)
	}
	resolved, err := filepath.EvalSymlinks(absolute)
	if err != nil {
		return rootIdentity{}, wrapDomainError(CodeInvalidArgument, "selected folder cannot be resolved", err)
	}
	info, err := os.Stat(resolved)
	if err != nil {
		return rootIdentity{}, wrapDomainError(CodeInvalidArgument, "selected folder cannot be inspected", err)
	}
	if !info.IsDir() {
		return rootIdentity{}, domainError(CodeInvalidArgument, "selected resource is not a folder")
	}
	return rootIdentity{resolvedPath: filepath.Clean(resolved), info: info}, nil
}

func (root rootIdentity) revalidate() error {
	current, err := os.Stat(root.resolvedPath)
	if err != nil {
		return wrapDomainError(CodeGrantInactive, "authorized folder is unavailable", err)
	}
	if !current.IsDir() || !os.SameFile(root.info, current) {
		return domainError(CodeGrantInactive, "authorized folder identity has changed")
	}
	return nil
}

func (root rootIdentity) resolve(logicalPath string, allowMissing bool) (string, error) {
	if err := validateLogicalPath(logicalPath); err != nil {
		return "", err
	}
	normalized := strings.ReplaceAll(logicalPath, `\`, "/")
	candidate := filepath.Join(root.resolvedPath, filepath.FromSlash(normalized))
	if !pathWithinRoot(root.resolvedPath, candidate) {
		return "", domainError(CodePathOutsideGrant, "logical path leaves the authorized folder")
	}

	resolved, err := filepath.EvalSymlinks(candidate)
	if err == nil {
		if !pathWithinRoot(root.resolvedPath, resolved) {
			return "", domainError(CodePathOutsideGrant, "logical path resolves outside the authorized folder")
		}
		return resolved, nil
	}
	if !allowMissing || !errors.Is(err, os.ErrNotExist) {
		return "", wrapDomainError(CodePathOutsideGrant, "logical path cannot be resolved safely", err)
	}

	parent := filepath.Dir(candidate)
	resolvedParent, parentErr := resolveNearestExistingParent(parent)
	if parentErr != nil {
		return "", wrapDomainError(CodePathOutsideGrant, "logical path parent cannot be resolved safely", parentErr)
	}
	if !pathWithinRoot(root.resolvedPath, resolvedParent) {
		return "", domainError(CodePathOutsideGrant, "logical path parent resolves outside the authorized folder")
	}
	return candidate, nil
}

func validateLogicalPath(logicalPath string) error {
	trimmed := strings.TrimSpace(logicalPath)
	if trimmed == "" || trimmed == "." {
		return domainError(CodeInvalidArgument, "logical path must identify a file")
	}
	if filepath.IsAbs(trimmed) || strings.HasPrefix(trimmed, "/") || strings.HasPrefix(trimmed, `\\`) {
		return domainError(CodePathOutsideGrant, "absolute paths are not accepted")
	}
	if len(trimmed) >= 2 && ((trimmed[0] >= 'A' && trimmed[0] <= 'Z') || (trimmed[0] >= 'a' && trimmed[0] <= 'z')) && trimmed[1] == ':' {
		return domainError(CodePathOutsideGrant, "volume-qualified paths are not accepted")
	}
	segments := strings.FieldsFunc(strings.ReplaceAll(trimmed, `\`, "/"), func(r rune) bool { return r == '/' })
	if len(segments) > 0 && strings.EqualFold(segments[0], ".gaea-writeback") {
		return domainError(CodePathOutsideGrant, "logical path uses a reserved local service namespace")
	}
	for _, segment := range segments {
		if segment == ".." {
			return domainError(CodePathOutsideGrant, "parent traversal is not accepted")
		}
	}
	cleaned := filepath.Clean(filepath.FromSlash(trimmed))
	if cleaned == ".." || strings.HasPrefix(cleaned, ".."+string(filepath.Separator)) {
		return domainError(CodePathOutsideGrant, "parent traversal is not accepted")
	}
	return nil
}

func resolveNearestExistingParent(path string) (string, error) {
	current := path
	for {
		resolved, err := filepath.EvalSymlinks(current)
		if err == nil {
			return resolved, nil
		}
		if !errors.Is(err, os.ErrNotExist) {
			return "", err
		}
		parent := filepath.Dir(current)
		if parent == current {
			return "", err
		}
		current = parent
	}
}

func pathWithinRoot(root, candidate string) bool {
	relative, err := filepath.Rel(root, candidate)
	if err != nil {
		return false
	}
	return relative == "." || (relative != ".." && !strings.HasPrefix(relative, ".."+string(filepath.Separator)))
}

func hashFile(path string, maximumBytes int64) (string, int64, error) {
	file, err := os.Open(path)
	if err != nil {
		return "", 0, err
	}
	defer file.Close()

	info, err := file.Stat()
	if err != nil {
		return "", 0, err
	}
	if !info.Mode().IsRegular() {
		return "", 0, fmt.Errorf("resource is not a regular file")
	}
	if maximumBytes > 0 && info.Size() > maximumBytes {
		return "", info.Size(), fmt.Errorf("file exceeds the configured size policy")
	}

	hasher := sha256.New()
	if _, err := io.Copy(hasher, file); err != nil {
		return "", info.Size(), err
	}
	return hex.EncodeToString(hasher.Sum(nil)), info.Size(), nil
}

func hashBytes(value []byte) string {
	sum := sha256.Sum256(value)
	return hex.EncodeToString(sum[:])
}
