import 'dart:convert';

import 'package:crypto/crypto.dart';

import '../domain/contracts.dart';
import '../domain/models.dart';

final class FakeLocalAccessAdapter implements LocalAccessAdapter {
  FakeLocalAccessAdapter({required this.hostStatus, DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final DateTime Function() _clock;
  HostStatus hostStatus;
  bool cancelNextSelection = false;
  bool conflictNextPreview = false;
  WritebackState nextApplyResult = WritebackState.succeeded;
  int applyCalls = 0;

  final Map<String, FolderGrant> _grants = {};
  final Map<String, WritebackPreview> _previews = {};
  final Map<String, LocalApplyResult> _results = {};
  final Set<String> _consumedTickets = {};
  final List<LocalAuditRow> _audit = [];
  int _idSequence = 0;

  @override
  Future<HostStatus> getHostStatus() async => hostStatus;

  @override
  Future<FolderSelection> selectFolder({
    required String officeId,
    required String workContextId,
    required OperationTicket ticket,
    required ForegroundIntent foregroundIntent,
  }) async {
    _consumeTicket(ticket, 'select_folder');
    if (!foregroundIntent.isFresh) {
      throw const AdapterException(
        'LOCAL_FOREGROUND_REQUIRED',
        'Folder selection requires a current foreground action.',
      );
    }
    if (cancelNextSelection) {
      cancelNextSelection = false;
      _appendAudit(officeId, workContextId, 'folder.select', 'cancelled');
      return FolderSelection(
        selectionToken: '',
        displayName: '',
        logicalRootHint: 'selection-cancelled',
        volumeKind: 'fixed',
        expiresAt: _clock(),
        cancelled: true,
      );
    }
    _appendAudit(officeId, workContextId, 'folder.select', 'succeeded');
    return FolderSelection(
      selectionToken: _nextId('selection'),
      displayName: 'Neo Station Workspace',
      logicalRootHint: 'local-root:selection',
      volumeKind: 'fixed',
      expiresAt: _clock().add(const Duration(minutes: 5)),
      cancelled: false,
    );
  }

  @override
  Future<FolderGrant> createFolderGrant({
    required String officeId,
    required String workContextId,
    required String userId,
    required FolderSelection selection,
    required Set<FolderOperation> operations,
    required DateTime expiresAt,
    required OperationTicket ticket,
  }) async {
    _consumeTicket(ticket, 'create_folder_grant');
    if (selection.cancelled || !selection.expiresAt.isAfter(_clock())) {
      throw const AdapterException(
        'LOCAL_SELECTION_EXPIRED',
        'Folder selection is unavailable.',
      );
    }
    if (operations.isEmpty ||
        operations.contains(FolderOperation.move) ||
        operations.contains(FolderOperation.delete)) {
      throw const AdapterException(
        'POLICY_DENIED',
        'Requested folder operations are not allowed by the development policy.',
      );
    }
    final grantId = _nextId('grant');
    final grant = FolderGrant(
      grantId: grantId,
      officeId: officeId,
      workContextId: workContextId,
      hostId: hostStatus.hostId,
      logicalRoot: 'local-root:$grantId',
      operations: Set.unmodifiable(operations),
      expiresAt: expiresAt,
      state: FolderGrantState.active,
      localDigest: _hash('$grantId:$officeId:$workContextId:$userId'),
      version: 1,
    );
    _grants[grantId] = grant;
    _appendAudit(officeId, workContextId, 'grant.create', 'succeeded');
    return grant;
  }

  @override
  Future<List<FolderGrant>> listFolderGrants({
    required String officeId,
    String? workContextId,
  }) async => _grants.values
      .where(
        (grant) =>
            grant.officeId == officeId &&
            (workContextId == null || grant.workContextId == workContextId),
      )
      .map((grant) {
        if (grant.state == FolderGrantState.active &&
            !grant.expiresAt.isAfter(_clock())) {
          final expired = grant.copyWith(
            state: FolderGrantState.expired,
            version: grant.version + 1,
          );
          _grants[grant.grantId] = expired;
          return expired;
        }
        return grant;
      })
      .toList(growable: false);

  @override
  Future<FolderGrant> revokeFolderGrant({
    required String officeId,
    required String grantId,
    required String reason,
  }) async {
    final grant = _grants[grantId];
    if (grant == null || grant.officeId != officeId) {
      throw const AdapterException(
        'LOCAL_GRANT_NOT_FOUND',
        'Folder grant is unavailable.',
      );
    }
    final revoked = grant.copyWith(
      state: FolderGrantState.revoked,
      version: grant.version + 1,
    );
    _grants[grantId] = revoked;
    _appendAudit(officeId, grant.workContextId, 'grant.revoke', 'succeeded');
    return revoked;
  }

  @override
  Future<WritebackPreview> prepareWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required List<ChangeSetEntry> entries,
    required OperationTicket ticket,
  }) async {
    _consumeTicket(ticket, 'prepare_writeback');
    if (!grant.isActive) {
      throw const AdapterException(
        'LOCAL_GRANT_INACTIVE',
        'Folder grant is not active on both sides.',
      );
    }
    if (conflictNextPreview) {
      conflictNextPreview = false;
      _appendAudit(
        intent.officeId,
        intent.workContextId,
        'writeback.prepare',
        'conflict',
      );
      throw const AdapterException(
        'LOCAL_BASELINE_CONFLICT',
        'The local baseline changed before preview.',
      );
    }
    var created = 0;
    var modified = 0;
    var moved = 0;
    var deleted = 0;
    final previewEntries = <PreviewFileEntry>[];
    for (final entry in entries) {
      switch (entry.operation) {
        case WritebackOperation.create:
          created += 1;
        case WritebackOperation.modify:
          modified += 1;
        case WritebackOperation.move:
          moved += 1;
        case WritebackOperation.delete:
          deleted += 1;
      }
      previewEntries.add(
        PreviewFileEntry(
          logicalPath: entry.logicalPath,
          operation: entry.operation,
          fromLogicalPath: entry.fromLogicalPath,
          beforeHash: entry.expectedBeforeHash,
          afterHash: entry.operation == WritebackOperation.delete
              ? null
              : _hashBytes(entry.content),
          mediaType: entry.mediaType,
          size: entry.content.length,
          textDiff: entry.mediaType.startsWith('text/')
              ? 'Contract mock diff; source files are not touched.'
              : null,
        ),
      );
    }
    final previewId = _nextId('preview');
    final preview = WritebackPreview(
      previewId: previewId,
      previewDigest: _hash(
        previewEntries
            .map((entry) => '${entry.logicalPath}:${entry.afterHash ?? ''}')
            .join('|'),
      ),
      version: 1,
      counts: WritebackCounts(
        created: created,
        modified: modified,
        moved: moved,
        deleted: deleted,
      ),
      entries: List.unmodifiable(previewEntries),
      operationId: _nextId('operation'),
    );
    _previews[previewId] = preview;
    _appendAudit(
      intent.officeId,
      intent.workContextId,
      'writeback.prepare',
      'succeeded',
    );
    return preview;
  }

  @override
  Future<List<PreviewFileEntry>> getWritebackPreview({
    required String previewId,
  }) async {
    final preview = _previews[previewId];
    if (preview == null) {
      throw const AdapterException(
        'LOCAL_OPERATION_NOT_FOUND',
        'Writeback preview is unavailable.',
      );
    }
    return preview.entries;
  }

  @override
  Future<LocalApplyResult> applyWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required OperationTicket ticket,
  }) async {
    final existing = _results[preview.operationId];
    if (existing != null) {
      return existing;
    }
    applyCalls += 1;
    _consumeTicket(ticket, 'apply_writeback');
    if (!grant.isActive ||
        intent.state != WritebackState.approved ||
        intent.previewId != preview.previewId ||
        intent.previewVersion != preview.version) {
      throw const AdapterException(
        'LOCAL_BASELINE_CONFLICT',
        'Apply preconditions do not match the approved preview.',
      );
    }
    final state = nextApplyResult;
    nextApplyResult = WritebackState.succeeded;
    final result = LocalApplyResult(
      result: state,
      resultDigest: _hash('${preview.operationId}:${state.name}'),
      safeSummary: switch (state) {
        WritebackState.succeeded =>
          'Contract mock applied ${preview.counts.total} approved entries.',
        WritebackState.conflict => 'Local baseline changed before apply.',
        WritebackState.failed => 'Local apply failed without source changes.',
        WritebackState.unknown =>
          'Local result requires manual verification and must not be replayed.',
        _ => 'Local apply returned ${state.name}.',
      },
      localAuditRef: _nextId('audit'),
    );
    _results[preview.operationId] = result;
    _appendAudit(
      intent.officeId,
      intent.workContextId,
      'writeback.apply',
      state.name,
    );
    return result;
  }

  @override
  Future<WritebackState> cancelLocalOperation({
    required String operationId,
  }) async {
    final existing = _results[operationId];
    if (existing != null) {
      return existing.result;
    }
    return WritebackState.cancelled;
  }

  @override
  Future<List<LocalAuditRow>> getLocalAuditSummary({
    required String officeId,
    String? workContextId,
    String? grantId,
    String? intentId,
  }) async => _audit
      .where(
        (row) =>
            row.officeId == officeId &&
            (workContextId == null || row.workContextId == workContextId) &&
            (grantId == null || row.grantId == grantId) &&
            (intentId == null || row.intentId == intentId),
      )
      .toList(growable: false);

  void setGrantState(String grantId, FolderGrantState state) {
    final grant = _grants[grantId];
    if (grant != null) {
      _grants[grantId] = grant.copyWith(
        state: state,
        version: grant.version + 1,
      );
    }
  }

  void _consumeTicket(OperationTicket ticket, String expectedAction) {
    if (ticket.action != expectedAction ||
        !ticket.expiresAt.isAfter(_clock()) ||
        !_consumedTickets.add(ticket.opaqueValue)) {
      throw const AdapterException(
        'LOCAL_TICKET_DENIED',
        'Operation ticket is invalid, expired, or already consumed.',
      );
    }
  }

  void _appendAudit(
    String officeId,
    String workContextId,
    String action,
    String result,
  ) {
    _audit.insert(
      0,
      LocalAuditRow(
        auditId: _nextId('audit'),
        traceId: _nextId('trace'),
        action: action,
        result: result,
        officeId: officeId,
        workContextId: workContextId,
        safeSummary: '$action $result with logical references only',
        occurredAt: _clock(),
      ),
    );
  }

  String _nextId(String prefix) {
    _idSequence += 1;
    return '$prefix-$_idSequence';
  }

  String _hash(String value) => sha256.convert(utf8.encode(value)).toString();

  String _hashBytes(List<int> value) => sha256.convert(value).toString();
}
