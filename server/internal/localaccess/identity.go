package localaccess

import (
	"context"
	"sync"
	"time"
)

type ClientIdentity struct {
	UserID         string
	SignatureState SignatureState
	ExpiresAt      time.Time
}

type ClientIdentityVerifier interface {
	Verify(ctx context.Context, ipcSessionTicket string, expectedUserID string) (ClientIdentity, error)
}

type MemoryIdentityVerifier struct {
	mu       sync.RWMutex
	clock    func() time.Time
	sessions map[string]ClientIdentity
}

func NewMemoryIdentityVerifier(clock func() time.Time) *MemoryIdentityVerifier {
	return &MemoryIdentityVerifier{
		clock:    clock,
		sessions: make(map[string]ClientIdentity),
	}
}

func (v *MemoryIdentityVerifier) Add(ipcSessionTicket string, identity ClientIdentity) {
	v.mu.Lock()
	defer v.mu.Unlock()
	v.sessions[ipcSessionTicket] = identity
}

func (v *MemoryIdentityVerifier) Verify(_ context.Context, ipcSessionTicket string, expectedUserID string) (ClientIdentity, error) {
	v.mu.RLock()
	identity, ok := v.sessions[ipcSessionTicket]
	v.mu.RUnlock()
	if !ok || identity.SignatureState != SignatureVerified || !identity.ExpiresAt.After(v.clock()) {
		return ClientIdentity{}, domainError(CodeClientUntrusted, "desktop IPC session is not trusted")
	}
	if expectedUserID != "" && !secureEqual(identity.UserID, expectedUserID) {
		return ClientIdentity{}, domainError(CodeClientUntrusted, "desktop IPC session user does not match the request")
	}
	return identity, nil
}
