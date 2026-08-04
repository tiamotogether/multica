package localaccess

import (
	"sort"
	"strings"
	"sync"
)

type AuditSink interface {
	Append(row AuditRow) error
	List(filter AuditFilter) []AuditRow
}

type MemoryAuditSink struct {
	mu   sync.RWMutex
	rows []AuditRow
}

func NewMemoryAuditSink() *MemoryAuditSink {
	return &MemoryAuditSink{}
}

func (s *MemoryAuditSink) Append(row AuditRow) error {
	row.SafeSummary = sanitizeAuditSummary(row.SafeSummary)
	s.mu.Lock()
	defer s.mu.Unlock()
	s.rows = append(s.rows, row)
	return nil
}

func (s *MemoryAuditSink) List(filter AuditFilter) []AuditRow {
	s.mu.RLock()
	defer s.mu.RUnlock()

	rows := make([]AuditRow, 0, len(s.rows))
	for _, row := range s.rows {
		if filter.OfficeID != "" && row.OfficeID != filter.OfficeID {
			continue
		}
		if filter.WorkContextID != "" && row.WorkContextID != filter.WorkContextID {
			continue
		}
		if filter.GrantID != "" && row.GrantID != filter.GrantID {
			continue
		}
		if filter.IntentID != "" && row.IntentID != filter.IntentID {
			continue
		}
		rows = append(rows, row)
	}

	sort.Slice(rows, func(i, j int) bool {
		return rows[i].OccurredAt.After(rows[j].OccurredAt)
	})
	return rows
}

func sanitizeAuditSummary(value string) string {
	fields := strings.Fields(value)
	for index, field := range fields {
		if strings.HasPrefix(field, "/") || strings.Contains(field, `:\`) || strings.HasPrefix(field, `\\`) {
			fields[index] = "[local-path-redacted]"
		}
	}
	return strings.Join(fields, " ")
}
