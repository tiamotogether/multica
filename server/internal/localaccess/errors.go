package localaccess

import "fmt"

type ErrorCode string

const (
	CodeClientUntrusted    ErrorCode = "IPC_CLIENT_UNTRUSTED"
	CodeProtocolMismatch   ErrorCode = "IPC_PROTOCOL_MISMATCH"
	CodeTicketDenied       ErrorCode = "LOCAL_TICKET_DENIED"
	CodeTicketExpired      ErrorCode = "LOCAL_TICKET_EXPIRED"
	CodeGrantNotFound      ErrorCode = "LOCAL_GRANT_NOT_FOUND"
	CodeGrantInactive      ErrorCode = "LOCAL_GRANT_INACTIVE"
	CodeBaselineConflict   ErrorCode = "LOCAL_BASELINE_CONFLICT"
	CodeResultUnknown      ErrorCode = "LOCAL_RESULT_UNKNOWN"
	CodeInvalidArgument    ErrorCode = "LOCAL_INVALID_ARGUMENT"
	CodeSelectionCancelled ErrorCode = "LOCAL_SELECTION_CANCELLED"
	CodeSelectionExpired   ErrorCode = "LOCAL_SELECTION_EXPIRED"
	CodePathOutsideGrant   ErrorCode = "LOCAL_PATH_OUTSIDE_GRANT"
	CodeOperationDenied    ErrorCode = "LOCAL_OPERATION_DENIED"
	CodeOperationNotFound  ErrorCode = "LOCAL_OPERATION_NOT_FOUND"
)

type DomainError struct {
	Code      ErrorCode
	Message   string
	Retryable bool
	Cause     error
}

func (e *DomainError) Error() string {
	if e.Cause == nil {
		return fmt.Sprintf("%s: %s", e.Code, e.Message)
	}
	return fmt.Sprintf("%s: %s: %v", e.Code, e.Message, e.Cause)
}

func (e *DomainError) Unwrap() error {
	return e.Cause
}

func domainError(code ErrorCode, message string) *DomainError {
	return &DomainError{Code: code, Message: message}
}

func wrapDomainError(code ErrorCode, message string, cause error) *DomainError {
	return &DomainError{Code: code, Message: message, Cause: cause}
}
