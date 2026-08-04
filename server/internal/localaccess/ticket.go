package localaccess

import (
	"context"
	"crypto/subtle"
	"sync"
	"time"
)

type TicketVerifier interface {
	VerifyAndConsume(ctx context.Context, token string, expected TicketExpectation) (TicketClaims, error)
}

type issuedTicket struct {
	claims        TicketClaims
	remainingUses uint32
}

// MemoryTicketVerifier is a deterministic adapter for contract tests and local
// development. Production wires an online control-plane introspection adapter
// or a signed-ticket verifier behind TicketVerifier.
type MemoryTicketVerifier struct {
	mu      sync.Mutex
	clock   func() time.Time
	tickets map[string]issuedTicket
}

func NewMemoryTicketVerifier(clock func() time.Time) *MemoryTicketVerifier {
	return &MemoryTicketVerifier{
		clock:   clock,
		tickets: make(map[string]issuedTicket),
	}
}

func (v *MemoryTicketVerifier) Issue(token string, claims TicketClaims, uses uint32) {
	v.mu.Lock()
	defer v.mu.Unlock()
	v.tickets[token] = issuedTicket{claims: claims, remainingUses: uses}
}

func (v *MemoryTicketVerifier) VerifyAndConsume(_ context.Context, token string, expected TicketExpectation) (TicketClaims, error) {
	v.mu.Lock()
	defer v.mu.Unlock()

	issued, ok := v.tickets[token]
	if !ok || issued.remainingUses == 0 {
		return TicketClaims{}, domainError(CodeTicketDenied, "operation ticket is invalid or already consumed")
	}
	if !issued.claims.ExpiresAt.After(v.clock()) {
		delete(v.tickets, token)
		return TicketClaims{}, domainError(CodeTicketExpired, "operation ticket has expired")
	}
	if !ticketMatches(issued.claims.TicketExpectation, expected) {
		return TicketClaims{}, domainError(CodeTicketDenied, "operation ticket claims do not match the request")
	}

	issued.remainingUses--
	if issued.remainingUses == 0 {
		delete(v.tickets, token)
	} else {
		v.tickets[token] = issued
	}
	return issued.claims, nil
}

func ticketMatches(actual, expected TicketExpectation) bool {
	return secureEqual(string(actual.Action), string(expected.Action)) &&
		optionalSecureEqual(actual.OfficeID, expected.OfficeID) &&
		optionalSecureEqual(actual.UserID, expected.UserID) &&
		optionalSecureEqual(actual.HostID, expected.HostID) &&
		optionalSecureEqual(actual.WorkContextID, expected.WorkContextID) &&
		optionalSecureEqual(actual.GrantID, expected.GrantID) &&
		optionalSecureEqual(actual.IntentID, expected.IntentID)
}

func optionalSecureEqual(actual, expected string) bool {
	if expected == "" {
		return true
	}
	return secureEqual(actual, expected)
}

func secureEqual(left, right string) bool {
	if len(left) != len(right) {
		return false
	}
	return subtle.ConstantTimeCompare([]byte(left), []byte(right)) == 1
}
