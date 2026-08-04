import 'package:fixnum/fixnum.dart';
import 'package:grpc/grpc.dart';
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart';

import '../domain/contracts.dart';
import '../domain/models.dart';
import '../generated/v1/local_access.pbgrpc.dart' as rpc;

final class GrpcLocalAccessAdapter implements LocalAccessAdapter {
  GrpcLocalAccessAdapter({
    required ClientChannel channel,
    required String ipcSessionTicket,
    required String userId,
    String Function()? traceIdGenerator,
    String Function()? requestIdGenerator,
    Duration requestTimeout = const Duration(seconds: 15),
  }) : _channel = channel,
       _client = rpc.LocalAccessClient(
         channel,
         options: CallOptions(timeout: requestTimeout),
       ),
       // ignore: prefer_initializing_formals
       _ipcSessionTicket = ipcSessionTicket,
       // ignore: prefer_initializing_formals
       _userId = userId,
       _traceIdGenerator = traceIdGenerator ?? _nextTraceId,
       _requestIdGenerator = requestIdGenerator ?? _nextRequestId;

  final ClientChannel _channel;
  final rpc.LocalAccessClient _client;
  final String _ipcSessionTicket;
  final String _userId;
  final String Function() _traceIdGenerator;
  final String Function() _requestIdGenerator;

  @override
  Future<HostStatus> getHostStatus() => _call(() async {
    final response = await _client.getHostStatus(
      rpc.GetHostStatusRequest(meta: _meta()),
    );
    _validateResponseMeta(response.meta);
    return HostStatus(
      hostId: response.hostId,
      platform: _platform(response.platform),
      serviceVersion: response.serviceVersion,
      protocolMajor: response.protocolMajor,
      protocolMinor: response.protocolMinor,
      capabilities: List.unmodifiable(response.capabilities),
      signatureState: _signatureState(response.signatureState),
      health: _hostHealth(response.health),
      lastAuditAt: response.hasLastAuditAt()
          ? response.lastAuditAt.toDateTime().toUtc()
          : null,
    );
  });

  @override
  Future<FolderSelection> selectFolder({
    required String officeId,
    required String workContextId,
    required OperationTicket ticket,
    required ForegroundIntent foregroundIntent,
  }) => _call(() async {
    if (!foregroundIntent.isFresh) {
      throw const AdapterException(
        'LOCAL_FOREGROUND_REQUIRED',
        'Folder selection requires a current foreground action.',
      );
    }
    final response = await _client.selectFolder(
      rpc.SelectFolderRequest(
        meta: _meta(),
        officeId: officeId,
        workContextId: workContextId,
        operationTicket: ticket.opaqueValue,
        foregroundUserAction: true,
      ),
    );
    _validateResponseMeta(response.meta);
    return FolderSelection(
      selectionToken: response.selectionToken,
      displayName: response.displayName,
      logicalRootHint: response.cancelled
          ? 'selection-cancelled'
          : response.logicalRootHint,
      volumeKind: response.volumeKind,
      expiresAt: response.hasExpiresAt()
          ? response.expiresAt.toDateTime().toUtc()
          : DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      cancelled: response.cancelled,
    );
  });

  @override
  Future<FolderGrant> createFolderGrant({
    required String officeId,
    required String workContextId,
    required String userId,
    required FolderSelection selection,
    required Set<FolderOperation> operations,
    required DateTime expiresAt,
    required OperationTicket ticket,
  }) => _call(() async {
    if (userId != _userId) {
      throw const AdapterException(
        'IPC_CLIENT_UNTRUSTED',
        'Folder grant user does not match the signed desktop session.',
      );
    }
    final response = await _client.createFolderGrant(
      rpc.CreateFolderGrantRequest(
        meta: _meta(),
        selectionToken: selection.selectionToken,
        officeId: officeId,
        workContextId: workContextId,
        userId: userId,
        operations: operations.map(_folderOperationToRpc),
        expiresAt: Timestamp.fromDateTime(expiresAt.toUtc()),
        operationTicket: ticket.opaqueValue,
      ),
    );
    _validateResponseMeta(response.meta);
    if (!response.hasGrant()) {
      throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'CreateFolderGrant response did not contain a grant summary.',
      );
    }
    return _grantFromRpc(response.grant);
  });

  @override
  Future<List<FolderGrant>> listFolderGrants({
    required String officeId,
    String? workContextId,
  }) => _call(() async {
    final response = await _client.listFolderGrants(
      rpc.ListFolderGrantsRequest(
        meta: _meta(),
        officeId: officeId,
        workContextId: workContextId,
      ),
    );
    _validateResponseMeta(response.meta);
    return response.grants.map(_grantFromRpc).toList(growable: false);
  });

  @override
  Future<FolderGrant> revokeFolderGrant({
    required String officeId,
    required String grantId,
    required String reason,
  }) => _call(() async {
    final response = await _client.revokeFolderGrant(
      rpc.RevokeFolderGrantRequest(
        meta: _meta(),
        officeId: officeId,
        grantId: grantId,
        reason: reason,
      ),
    );
    _validateResponseMeta(response.meta);
    final grants = await listFolderGrants(officeId: officeId);
    return grants.firstWhere(
      (grant) => grant.grantId == grantId,
      orElse: () => throw const AdapterException(
        'LOCAL_GRANT_NOT_FOUND',
        'Revoked grant summary is unavailable.',
      ),
    );
  });

  @override
  Future<WritebackPreview> prepareWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required List<ChangeSetEntry> entries,
    required OperationTicket ticket,
  }) => _call(() async {
    final response = await _client.prepareWriteback(
      rpc.PrepareWritebackRequest(
        meta: _meta(),
        officeId: intent.officeId,
        intentId: intent.intentId,
        grantId: grant.local.grantId,
        baseRevision: intent.baseRevision,
        changeSetHash: intent.changeSetHash,
        operationTicket: ticket.opaqueValue,
        entries: entries.map(
          (entry) => rpc.ChangeSetEntry(
            logicalPath: entry.logicalPath,
            operation: _writebackOperationToRpc(entry.operation),
            fromLogicalPath: entry.fromLogicalPath,
            expectedBeforeHash: entry.expectedBeforeHash,
            content: entry.content,
            mediaType: entry.mediaType,
          ),
        ),
      ),
    );
    _validateResponseMeta(response.meta);
    final allEntries = <PreviewFileEntry>[
      ...response.firstPage.map(_previewEntryFromRpc),
    ];
    var cursor = response.hasNextCursor() ? response.nextCursor : null;
    while (cursor != null && cursor.isNotEmpty) {
      final page = await _client.getWritebackPreview(
        rpc.GetWritebackPreviewRequest(
          meta: _meta(),
          previewId: response.previewId,
          cursor: cursor,
          pageSize: 100,
        ),
      );
      _validateResponseMeta(page.meta);
      allEntries.addAll(page.entries.map(_previewEntryFromRpc));
      cursor = page.hasNextCursor() ? page.nextCursor : null;
    }
    final counts = response.counts;
    return WritebackPreview(
      previewId: response.previewId,
      previewDigest: response.previewDigest,
      version: response.version.toInt(),
      counts: WritebackCounts(
        created: counts.created,
        modified: counts.modified,
        moved: counts.moved,
        deleted: counts.deleted,
      ),
      entries: List.unmodifiable(allEntries),
      operationId: response.operationId,
    );
  });

  @override
  Future<List<PreviewFileEntry>> getWritebackPreview({
    required String previewId,
  }) => _call(() async {
    final entries = <PreviewFileEntry>[];
    String? cursor;
    do {
      final response = await _client.getWritebackPreview(
        rpc.GetWritebackPreviewRequest(
          meta: _meta(),
          previewId: previewId,
          cursor: cursor,
          pageSize: 100,
        ),
      );
      _validateResponseMeta(response.meta);
      entries.addAll(response.entries.map(_previewEntryFromRpc));
      cursor = response.hasNextCursor() ? response.nextCursor : null;
    } while (cursor != null && cursor.isNotEmpty);
    return List.unmodifiable(entries);
  });

  @override
  Future<LocalApplyResult> applyWriteback({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required OperationTicket ticket,
  }) => _call(() async {
    final response = await _client.applyWriteback(
      rpc.ApplyWritebackRequest(
        meta: _meta(),
        officeId: intent.officeId,
        intentId: intent.intentId,
        grantId: grant.local.grantId,
        previewId: preview.previewId,
        previewVersion: Int64(preview.version),
        applyTicket: ticket.opaqueValue,
        operationId: preview.operationId,
      ),
    );
    _validateResponseMeta(response.meta);
    return LocalApplyResult(
      result: _writebackResultFromRpc(response.result),
      resultDigest: response.resultDigest,
      safeSummary: response.safeSummary,
      localAuditRef: response.localAuditRef,
    );
  });

  @override
  Future<WritebackState> cancelLocalOperation({required String operationId}) =>
      _call(() async {
        final response = await _client.cancelLocalOperation(
          rpc.CancelLocalOperationRequest(
            meta: _meta(),
            operationId: operationId,
          ),
        );
        _validateResponseMeta(response.meta);
        return _localOperationStateFromRpc(response.state);
      });

  @override
  Future<List<LocalAuditRow>> getLocalAuditSummary({
    required String officeId,
    String? workContextId,
    String? grantId,
    String? intentId,
  }) => _call(() async {
    final rows = <LocalAuditRow>[];
    String? cursor;
    do {
      final response = await _client.getLocalAuditSummary(
        rpc.GetLocalAuditSummaryRequest(
          meta: _meta(),
          officeId: officeId,
          workContextId: workContextId,
          grantId: grantId,
          intentId: intentId,
          cursor: cursor,
          pageSize: 100,
        ),
      );
      _validateResponseMeta(response.meta);
      rows.addAll(response.rows.map(_auditRowFromRpc));
      cursor = response.hasNextCursor() ? response.nextCursor : null;
    } while (cursor != null && cursor.isNotEmpty);
    return List.unmodifiable(rows);
  });

  Future<void> close() => _channel.shutdown();

  rpc.RequestMeta _meta() => rpc.RequestMeta(
    protocolMajor: 1,
    protocolMinor: 0,
    ipcSessionTicket: _ipcSessionTicket,
    traceId: _traceIdGenerator(),
    requestId: _requestIdGenerator(),
  );

  void _validateResponseMeta(rpc.ResponseMeta meta) {
    if (meta.protocolMajor != 1) {
      throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'Local Access response uses an incompatible protocol major.',
      );
    }
  }

  Future<T> _call<T>(Future<T> Function() action) async {
    try {
      return await action();
    } on GrpcError catch (error) {
      final message = error.message ?? 'Local Access RPC failed.';
      final separator = message.indexOf(':');
      final domainCode = separator > 0
          ? message.substring(0, separator).trim()
          : _grpcFallbackCode(error.code);
      final safeMessage = separator > 0
          ? message.substring(separator + 1).trim()
          : message;
      throw AdapterException(domainCode, safeMessage);
    }
  }
}

FolderGrant _grantFromRpc(rpc.FolderGrantSummary value) => FolderGrant(
  grantId: value.grantId,
  officeId: value.officeId,
  workContextId: value.workContextId,
  hostId: value.hostId,
  logicalRoot: value.logicalRoot,
  operations: value.operations.map(_folderOperationFromRpc).toSet(),
  expiresAt: value.expiresAt.toDateTime().toUtc(),
  state: _grantStateFromRpc(value.state),
  localDigest: value.localDigest,
  version: value.version.toInt(),
);

PreviewFileEntry _previewEntryFromRpc(rpc.WritebackPreviewEntry value) =>
    PreviewFileEntry(
      logicalPath: value.logicalPath,
      operation: _writebackOperationFromRpc(value.operation),
      fromLogicalPath: value.hasFromLogicalPath()
          ? value.fromLogicalPath
          : null,
      beforeHash: value.hasBeforeHash() ? value.beforeHash : null,
      afterHash: value.hasAfterHash() ? value.afterHash : null,
      mediaType: value.mediaType,
      size: value.size.toInt(),
      textDiff: value.hasTextDiff() ? value.textDiff : null,
      diffRef: value.hasDiffRef() ? value.diffRef : null,
    );

LocalAuditRow _auditRowFromRpc(rpc.LocalAuditRow value) => LocalAuditRow(
  auditId: value.auditId,
  traceId: value.traceId,
  action: value.action,
  result: value.result,
  officeId: value.officeId,
  workContextId: value.hasWorkContextId() ? value.workContextId : null,
  grantId: value.hasGrantId() ? value.grantId : null,
  intentId: value.hasIntentId() ? value.intentId : null,
  safeSummary: value.safeSummary,
  occurredAt: value.occurredAt.toDateTime().toUtc(),
);

String _platform(rpc.Platform value) => switch (value.value) {
  1 => 'macos',
  2 => 'windows',
  _ => 'unknown',
};

SignatureState _signatureState(rpc.SignatureState value) =>
    switch (value.value) {
      1 => SignatureState.verified,
      3 => SignatureState.rejected,
      _ => SignatureState.unverified,
    };

HostHealth _hostHealth(rpc.HostHealth value) => switch (value.value) {
  1 => HostHealth.healthy,
  2 => HostHealth.degraded,
  _ => HostHealth.offline,
};

rpc.FolderOperation _folderOperationToRpc(FolderOperation value) =>
    switch (value) {
      FolderOperation.read => rpc.FolderOperation.FOLDER_OPERATION_READ,
      FolderOperation.modify => rpc.FolderOperation.FOLDER_OPERATION_MODIFY,
      FolderOperation.create => rpc.FolderOperation.FOLDER_OPERATION_CREATE,
      FolderOperation.move => rpc.FolderOperation.FOLDER_OPERATION_MOVE,
      FolderOperation.delete => rpc.FolderOperation.FOLDER_OPERATION_DELETE,
    };

FolderOperation _folderOperationFromRpc(rpc.FolderOperation value) =>
    switch (value.value) {
      1 => FolderOperation.read,
      2 => FolderOperation.modify,
      3 => FolderOperation.create,
      4 => FolderOperation.move,
      5 => FolderOperation.delete,
      _ => throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'Local Access returned an unsupported folder operation.',
      ),
    };

FolderGrantState _grantStateFromRpc(rpc.FolderGrantState value) =>
    switch (value.value) {
      1 => FolderGrantState.pending,
      2 => FolderGrantState.active,
      3 => FolderGrantState.revoked,
      4 => FolderGrantState.expired,
      _ => FolderGrantState.invalid,
    };

rpc.WritebackOperation _writebackOperationToRpc(WritebackOperation value) =>
    switch (value) {
      WritebackOperation.create =>
        rpc.WritebackOperation.WRITEBACK_OPERATION_CREATE,
      WritebackOperation.modify =>
        rpc.WritebackOperation.WRITEBACK_OPERATION_MODIFY,
      WritebackOperation.move =>
        rpc.WritebackOperation.WRITEBACK_OPERATION_MOVE,
      WritebackOperation.delete =>
        rpc.WritebackOperation.WRITEBACK_OPERATION_DELETE,
    };

WritebackOperation _writebackOperationFromRpc(rpc.WritebackOperation value) =>
    switch (value.value) {
      1 => WritebackOperation.create,
      2 => WritebackOperation.modify,
      3 => WritebackOperation.move,
      4 => WritebackOperation.delete,
      _ => throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'Local Access returned an unsupported writeback operation.',
      ),
    };

WritebackState _writebackResultFromRpc(rpc.WritebackResult value) =>
    switch (value.value) {
      1 => WritebackState.succeeded,
      2 => WritebackState.conflict,
      3 => WritebackState.failed,
      _ => WritebackState.unknown,
    };

WritebackState _localOperationStateFromRpc(rpc.LocalOperationState value) =>
    switch (value.value) {
      1 => WritebackState.previewReady,
      2 => WritebackState.applying,
      3 => WritebackState.succeeded,
      4 => WritebackState.conflict,
      5 => WritebackState.failed,
      6 => WritebackState.cancelled,
      _ => WritebackState.unknown,
    };

String _grpcFallbackCode(int code) => switch (code) {
  StatusCode.unauthenticated => 'IPC_CLIENT_UNTRUSTED',
  StatusCode.failedPrecondition => 'IPC_PROTOCOL_MISMATCH',
  StatusCode.permissionDenied => 'LOCAL_TICKET_DENIED',
  StatusCode.deadlineExceeded => 'LOCAL_TICKET_EXPIRED',
  StatusCode.notFound => 'LOCAL_GRANT_NOT_FOUND',
  StatusCode.aborted => 'LOCAL_BASELINE_CONFLICT',
  StatusCode.unknown => 'LOCAL_RESULT_UNKNOWN',
  _ => 'LOCAL_RPC_FAILED',
};

int _traceSequence = 0;
int _requestSequence = 0;

String _nextTraceId() {
  _traceSequence += 1;
  return 'local-trace-${DateTime.now().toUtc().microsecondsSinceEpoch}-$_traceSequence';
}

String _nextRequestId() {
  _requestSequence += 1;
  return 'local-request-${DateTime.now().toUtc().microsecondsSinceEpoch}-$_requestSequence';
}
