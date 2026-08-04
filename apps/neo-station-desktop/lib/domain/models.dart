import 'dart:convert';

enum ViewPhase {
  loading,
  refreshing,
  ready,
  empty,
  denied,
  offline,
  reconnecting,
  conflict,
  desktopServiceOffline,
  protocolMismatch,
  localResultUnknown,
}

enum HandoffState { created, claimed, completed, expired, cancelled }

enum FolderGrantState { pending, active, revoked, expired, invalid }

enum WritebackState {
  draft,
  previewReady,
  approved,
  applying,
  succeeded,
  conflict,
  failed,
  cancelled,
  unknown,
}

enum FolderOperation { read, modify, create, move, delete }

enum WritebackOperation { create, modify, move, delete }

enum HostHealth { healthy, degraded, offline }

enum SignatureState { verified, unverified, rejected }

final class AdapterException implements Exception {
  const AdapterException(
    this.code,
    this.message, {
    this.traceId,
    this.retryable = false,
  });

  final String code;
  final String message;
  final String? traceId;
  final bool retryable;

  @override
  String toString() => '$code: $message';
}

final class CapabilityAction {
  const CapabilityAction({
    required this.action,
    required this.enabled,
    required this.requiresConfirmation,
    this.disabledReasonCode,
  });

  final String action;
  final bool enabled;
  final bool requiresConfirmation;
  final String? disabledReasonCode;
}

final class HandoffPackage {
  HandoffPackage({
    required this.handoffId,
    required this.officeId,
    required this.officeName,
    required this.workContextId,
    required this.workTitle,
    required this.materialRevision,
    required this.action,
    required this.requiredResources,
    required this.expiresAt,
    required this.state,
    required this.version,
    required this.capabilities,
  }) {
    for (final resource in requiredResources) {
      requireLogicalReference(resource, field: 'requiredResources');
    }
  }

  final String handoffId;
  final String officeId;
  final String officeName;
  final String workContextId;
  final String workTitle;
  final String materialRevision;
  final String action;
  final List<String> requiredResources;
  final DateTime expiresAt;
  final HandoffState state;
  final int version;
  final List<CapabilityAction> capabilities;

  HandoffPackage copyWith({HandoffState? state, int? version}) =>
      HandoffPackage(
        handoffId: handoffId,
        officeId: officeId,
        officeName: officeName,
        workContextId: workContextId,
        workTitle: workTitle,
        materialRevision: materialRevision,
        action: action,
        requiredResources: List.unmodifiable(requiredResources),
        expiresAt: expiresAt,
        state: state ?? this.state,
        version: version ?? this.version,
        capabilities: List.unmodifiable(capabilities),
      );
}

final class ClaimResult {
  const ClaimResult({
    required this.handoff,
    required this.operationTicket,
    required this.traceId,
  });

  final HandoffPackage handoff;
  final OperationTicket operationTicket;
  final String traceId;
}

final class HostStatus {
  const HostStatus({
    required this.hostId,
    required this.platform,
    required this.serviceVersion,
    required this.protocolMajor,
    required this.protocolMinor,
    required this.capabilities,
    required this.signatureState,
    required this.health,
    this.lastAuditAt,
  });

  final String hostId;
  final String platform;
  final String serviceVersion;
  final int protocolMajor;
  final int protocolMinor;
  final List<String> capabilities;
  final SignatureState signatureState;
  final HostHealth health;
  final DateTime? lastAuditAt;

  bool get canMutate =>
      health == HostHealth.healthy && signatureState == SignatureState.verified;
}

final class OperationTicket {
  const OperationTicket({
    required this.opaqueValue,
    required this.action,
    required this.expiresAt,
    required this.nonceRef,
  });

  final String opaqueValue;
  final String action;
  final DateTime expiresAt;
  final String nonceRef;
}

final class ForegroundIntent {
  ForegroundIntent._(this.createdAt, this.nonce);

  final DateTime createdAt;
  final String nonce;

  static int _sequence = 0;

  static ForegroundIntent fromUserAction() {
    _sequence += 1;
    final now = DateTime.now().toUtc();
    return ForegroundIntent._(now, '${now.microsecondsSinceEpoch}-$_sequence');
  }

  bool get isFresh =>
      DateTime.now().toUtc().difference(createdAt).inSeconds < 30;
}

final class FolderSelection {
  FolderSelection({
    required this.selectionToken,
    required this.displayName,
    required this.logicalRootHint,
    required this.volumeKind,
    required this.expiresAt,
    required this.cancelled,
  }) {
    requireLogicalReference(logicalRootHint, field: 'logicalRootHint');
  }

  final String selectionToken;
  final String displayName;
  final String logicalRootHint;
  final String volumeKind;
  final DateTime expiresAt;
  final bool cancelled;
}

final class FolderGrant {
  FolderGrant({
    required this.grantId,
    required this.officeId,
    required this.workContextId,
    required this.hostId,
    required this.logicalRoot,
    required this.operations,
    required this.expiresAt,
    required this.state,
    required this.localDigest,
    required this.version,
  }) {
    requireLogicalReference(logicalRoot, field: 'logicalRoot');
  }

  final String grantId;
  final String officeId;
  final String workContextId;
  final String hostId;
  final String logicalRoot;
  final Set<FolderOperation> operations;
  final DateTime expiresAt;
  final FolderGrantState state;
  final String localDigest;
  final int version;

  FolderGrant copyWith({FolderGrantState? state, int? version}) => FolderGrant(
    grantId: grantId,
    officeId: officeId,
    workContextId: workContextId,
    hostId: hostId,
    logicalRoot: logicalRoot,
    operations: Set.unmodifiable(operations),
    expiresAt: expiresAt,
    state: state ?? this.state,
    localDigest: localDigest,
    version: version ?? this.version,
  );
}

final class CloudGrantSummary {
  CloudGrantSummary({
    required this.grantId,
    required this.officeId,
    required this.workContextId,
    required this.hostId,
    required this.logicalRoot,
    required this.operations,
    required this.expiresAt,
    required this.state,
    required this.version,
  }) {
    requireLogicalReference(logicalRoot, field: 'logicalRoot');
  }

  final String grantId;
  final String officeId;
  final String workContextId;
  final String hostId;
  final String logicalRoot;
  final Set<FolderOperation> operations;
  final DateTime expiresAt;
  final FolderGrantState state;
  final int version;
}

final class MergedFolderGrant {
  const MergedFolderGrant({required this.local, required this.cloud});

  final FolderGrant local;
  final CloudGrantSummary cloud;

  bool get isActive =>
      local.state == FolderGrantState.active &&
      cloud.state == FolderGrantState.active &&
      local.officeId == cloud.officeId &&
      local.workContextId == cloud.workContextId &&
      local.hostId == cloud.hostId &&
      local.logicalRoot == cloud.logicalRoot &&
      local.operations.length == cloud.operations.length &&
      local.operations.containsAll(cloud.operations);
}

final class ChangeSetEntry {
  ChangeSetEntry({
    required this.logicalPath,
    required this.operation,
    required this.mediaType,
    this.fromLogicalPath,
    this.expectedBeforeHash,
    this.content = const <int>[],
  }) {
    requireLogicalReference(logicalPath, field: 'logicalPath');
    if (fromLogicalPath != null) {
      requireLogicalReference(fromLogicalPath!, field: 'fromLogicalPath');
    }
  }

  final String logicalPath;
  final WritebackOperation operation;
  final String? fromLogicalPath;
  final String? expectedBeforeHash;
  final List<int> content;
  final String mediaType;
}

final class WritebackCounts {
  const WritebackCounts({
    required this.created,
    required this.modified,
    required this.moved,
    required this.deleted,
  });

  final int created;
  final int modified;
  final int moved;
  final int deleted;

  int get total => created + modified + moved + deleted;
}

final class PreviewFileEntry {
  PreviewFileEntry({
    required this.logicalPath,
    required this.operation,
    required this.mediaType,
    required this.size,
    this.fromLogicalPath,
    this.beforeHash,
    this.afterHash,
    this.textDiff,
    this.diffRef,
  }) {
    requireLogicalReference(logicalPath, field: 'logicalPath');
    if (fromLogicalPath != null) {
      requireLogicalReference(fromLogicalPath!, field: 'fromLogicalPath');
    }
  }

  final String logicalPath;
  final WritebackOperation operation;
  final String? fromLogicalPath;
  final String? beforeHash;
  final String? afterHash;
  final String mediaType;
  final int size;
  final String? textDiff;
  final String? diffRef;
}

final class WritebackPreview {
  const WritebackPreview({
    required this.previewId,
    required this.previewDigest,
    required this.version,
    required this.counts,
    required this.entries,
    required this.operationId,
  });

  final String previewId;
  final String previewDigest;
  final int version;
  final WritebackCounts counts;
  final List<PreviewFileEntry> entries;
  final String operationId;
}

final class WritebackIntent {
  const WritebackIntent({
    required this.intentId,
    required this.officeId,
    required this.workContextId,
    required this.grantId,
    required this.baseRevision,
    required this.changeSetHash,
    required this.state,
    required this.version,
    this.previewId,
    this.previewVersion,
  });

  final String intentId;
  final String officeId;
  final String workContextId;
  final String grantId;
  final String baseRevision;
  final String changeSetHash;
  final WritebackState state;
  final int version;
  final String? previewId;
  final int? previewVersion;

  WritebackIntent copyWith({
    WritebackState? state,
    int? version,
    String? previewId,
    int? previewVersion,
  }) => WritebackIntent(
    intentId: intentId,
    officeId: officeId,
    workContextId: workContextId,
    grantId: grantId,
    baseRevision: baseRevision,
    changeSetHash: changeSetHash,
    state: state ?? this.state,
    version: version ?? this.version,
    previewId: previewId ?? this.previewId,
    previewVersion: previewVersion ?? this.previewVersion,
  );
}

final class LocalApplyResult {
  const LocalApplyResult({
    required this.result,
    required this.resultDigest,
    required this.safeSummary,
    required this.localAuditRef,
  });

  final WritebackState result;
  final String resultDigest;
  final String safeSummary;
  final String localAuditRef;
}

final class LocalAuditRow {
  const LocalAuditRow({
    required this.auditId,
    required this.traceId,
    required this.action,
    required this.result,
    required this.officeId,
    required this.safeSummary,
    required this.occurredAt,
    this.workContextId,
    this.grantId,
    this.intentId,
  });

  final String auditId;
  final String traceId;
  final String action;
  final String result;
  final String officeId;
  final String? workContextId;
  final String? grantId;
  final String? intentId;
  final String safeSummary;
  final DateTime occurredAt;
}

final class GaeaEvent {
  const GaeaEvent({
    required this.schemaVersion,
    required this.eventId,
    required this.officeId,
    required this.sequence,
    required this.aggregateType,
    required this.aggregateId,
    required this.aggregateVersion,
    required this.eventType,
    required this.occurredAt,
    required this.traceId,
    required this.payload,
  });

  final int schemaVersion;
  final String eventId;
  final String officeId;
  final int sequence;
  final String aggregateType;
  final String aggregateId;
  final int aggregateVersion;
  final String eventType;
  final DateTime occurredAt;
  final String traceId;
  final Map<String, Object?> payload;

  static GaeaEvent parse(Object? value) {
    final map = value is String ? jsonDecode(value) : value;
    if (map is! Map<String, Object?>) {
      throw const FormatException('event envelope must be an object');
    }
    return GaeaEvent(
      schemaVersion: _requiredInt(map, 'schemaVersion'),
      eventId: _requiredString(map, 'eventId'),
      officeId: _requiredString(map, 'officeId'),
      sequence: _requiredInt(map, 'sequence'),
      aggregateType: _requiredString(map, 'aggregateType'),
      aggregateId: _requiredString(map, 'aggregateId'),
      aggregateVersion: _requiredInt(map, 'aggregateVersion'),
      eventType: _requiredString(map, 'eventType'),
      occurredAt: DateTime.parse(_requiredString(map, 'occurredAt')).toUtc(),
      traceId: _requiredString(map, 'traceId'),
      payload: map['payload'] is Map<String, Object?>
          ? Map.unmodifiable(map['payload']! as Map<String, Object?>)
          : const <String, Object?>{},
    );
  }
}

final class DesktopSnapshot {
  const DesktopSnapshot({
    required this.phase,
    required this.officeId,
    required this.officeName,
    required this.cloudConnected,
    required this.lastAcknowledgedSequence,
    required this.grants,
    required this.auditRows,
    this.hostStatus,
    this.handoff,
    this.preview,
    this.writebackIntent,
    this.lastApplyResult,
    this.message,
    this.traceId,
  });

  factory DesktopSnapshot.initial({
    required String officeId,
    required String officeName,
  }) => DesktopSnapshot(
    phase: ViewPhase.loading,
    officeId: officeId,
    officeName: officeName,
    cloudConnected: true,
    lastAcknowledgedSequence: 0,
    grants: const <MergedFolderGrant>[],
    auditRows: const <LocalAuditRow>[],
  );

  final ViewPhase phase;
  final String officeId;
  final String officeName;
  final bool cloudConnected;
  final int lastAcknowledgedSequence;
  final HostStatus? hostStatus;
  final HandoffPackage? handoff;
  final List<MergedFolderGrant> grants;
  final WritebackPreview? preview;
  final WritebackIntent? writebackIntent;
  final LocalApplyResult? lastApplyResult;
  final List<LocalAuditRow> auditRows;
  final String? message;
  final String? traceId;

  DesktopSnapshot copyWith({
    ViewPhase? phase,
    String? officeId,
    String? officeName,
    bool? cloudConnected,
    int? lastAcknowledgedSequence,
    HostStatus? hostStatus,
    HandoffPackage? handoff,
    List<MergedFolderGrant>? grants,
    WritebackPreview? preview,
    WritebackIntent? writebackIntent,
    LocalApplyResult? lastApplyResult,
    List<LocalAuditRow>? auditRows,
    String? message,
    String? traceId,
    bool clearMessage = false,
    bool clearPreview = false,
    bool clearApplyResult = false,
  }) => DesktopSnapshot(
    phase: phase ?? this.phase,
    officeId: officeId ?? this.officeId,
    officeName: officeName ?? this.officeName,
    cloudConnected: cloudConnected ?? this.cloudConnected,
    lastAcknowledgedSequence:
        lastAcknowledgedSequence ?? this.lastAcknowledgedSequence,
    hostStatus: hostStatus ?? this.hostStatus,
    handoff: handoff ?? this.handoff,
    grants: grants ?? this.grants,
    preview: clearPreview ? null : preview ?? this.preview,
    writebackIntent: writebackIntent ?? this.writebackIntent,
    lastApplyResult: clearApplyResult
        ? null
        : lastApplyResult ?? this.lastApplyResult,
    auditRows: auditRows ?? this.auditRows,
    message: clearMessage ? null : message ?? this.message,
    traceId: traceId ?? this.traceId,
  );
}

String requireLogicalReference(String value, {required String field}) {
  final trimmed = value.trim();
  if (trimmed.isEmpty ||
      trimmed.startsWith('/') ||
      trimmed.startsWith(r'\\') ||
      RegExp(r'^[A-Za-z]:[\\/]').hasMatch(trimmed) ||
      trimmed.replaceAll(r'\', '/').split('/').contains('..')) {
    throw FormatException(
      '$field must be a logical reference, not a local path',
    );
  }
  return trimmed;
}

String _requiredString(Map<String, Object?> map, String key) {
  final value = map[key];
  if (value is! String || value.isEmpty) {
    throw FormatException('$key must be a non-empty string');
  }
  return value;
}

int _requiredInt(Map<String, Object?> map, String key) {
  final value = map[key];
  if (value is! int) {
    throw FormatException('$key must be an integer');
  }
  return value;
}
