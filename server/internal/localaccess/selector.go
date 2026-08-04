package localaccess

import (
	"context"
	"sync"
)

type FolderSelector interface {
	SelectFolder(ctx context.Context) (selection FolderSelection, cancelled bool, err error)
}

type QueuedFolderSelector struct {
	mu         sync.Mutex
	selections []FolderSelection
	cancelNext bool
}

func NewQueuedFolderSelector(selections ...FolderSelection) *QueuedFolderSelector {
	return &QueuedFolderSelector{selections: selections}
}

func (s *QueuedFolderSelector) CancelNext() {
	s.mu.Lock()
	defer s.mu.Unlock()
	s.cancelNext = true
}

func (s *QueuedFolderSelector) SelectFolder(_ context.Context) (FolderSelection, bool, error) {
	s.mu.Lock()
	defer s.mu.Unlock()
	if s.cancelNext {
		s.cancelNext = false
		return FolderSelection{}, true, nil
	}
	if len(s.selections) == 0 {
		return FolderSelection{}, false, domainError(CodeInvalidArgument, "no folder selector result is available")
	}
	selection := s.selections[0]
	s.selections = s.selections[1:]
	return selection, false, nil
}
