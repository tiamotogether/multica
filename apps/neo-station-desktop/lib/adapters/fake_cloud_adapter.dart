import 'dart:async';

import '../domain/contracts.dart';
import '../domain/models.dart';

final class FakeCloudAdapter implements CloudAdapter {
  FakeCloudAdapter({DateTime Function()? clock})
    : _clock = clock ?? (() => DateTime.now().toUtc());

  final DateTime Function() _clock;
  final Map<String, HandoffPackage> _handoffs = {};
  final Map<String, CloudGrantSummary> _grants = {};
  final Map<String, WritebackIntent> _intents = {};
  final StreamController<GaeaEvent> _events = StreamController.broadcast();
  int _sequence = 0;
  int _idSequence = 0;

  String? nextFailureCode;
  bool failNextGrantRegistration = false;
  bool failNextResultReport = false;
  int resultReportCalls = 0;
  int lastAcknowledgedSequence = 0;

  void seedHandoff(HandoffPackage handoff) {
    _handoffs[handoff.handoffId] = handoff;
  }

  WritebackIntent approveIntent(String intentId) {
    final intent = _intents[intentId];
    if (intent == null || intent.state != WritebackState.previewReady) {
      throw const AdapterException(
        'VERSION_CONFLICT',
        'Only a current preview can be approved.',
      );
    }
    final approved = intent.copyWith(
      state: WritebackState.approved,
      version: intent.version + 1,
    );
    _intents[intentId] = approved;
    _emit(
      officeId: approved.officeId,
      aggregateType: 'writeback',
      aggregateId: approved.intentId,
      aggregateVersion: approved.version,
      eventType: 'writeback.approved',
    );
    return approved;
  }

  void setGrantState(String grantId, FolderGrantState state) {
    final grant = _grants[grantId];
    if (grant == null) {
      return;
    }
    _grants[grantId] = CloudGrantSummary(
      grantId: grant.grantId,
      officeId: grant.officeId,
      workContextId: grant.workContextId,
      hostId: grant.hostId,
      logicalRoot: grant.logicalRoot,
      operations: grant.operations,
      expiresAt: grant.expiresAt,
      state: state,
      version: grant.version + 1,
    );
  }

  @override
  Future<HandoffPackage> getHandoff({
    required String officeId,
    required String handoffId,
  }) async {
    _failIfRequested();
    final handoff = _handoffs[handoffId];
    if (handoff == null || handoff.officeId != officeId) {
      throw const AdapterException(
        'RESOURCE_NOT_FOUND',
        'Handoff is unavailable.',
      );
    }
    return handoff;
  }

  @override
  Future<ClaimResult> claimHandoff({
    required HandoffPackage handoff,
    required String desktopSessionId,
    required String hostId,
    required String idempotencyKey,
  }) async {
    _failIfRequested();
    final current = _handoffs[handoff.handoffId];
    if (current == null ||
        current.version != handoff.version ||
        current.state != HandoffState.created ||
        !current.expiresAt.isAfter(_clock())) {
      throw const AdapterException(
        'VERSION_CONFLICT',
        'Handoff changed before claim.',
      );
    }
    if (desktopSessionId.isEmpty || hostId.isEmpty || idempotencyKey.isEmpty) {
      throw const AdapterException(
        'VALIDATION_FAILED',
        'Desktop session, host, and idempotency key are required.',
      );
    }
    final claimed = current.copyWith(
      state: HandoffState.claimed,
      version: current.version + 1,
    );
    _handoffs[handoff.handoffId] = claimed;
    _emit(
      officeId: claimed.officeId,
      aggregateType: 'handoff',
      aggregateId: claimed.handoffId,
      aggregateVersion: claimed.version,
      eventType: 'handoff.claimed',
    );
    return ClaimResult(
      handoff: claimed,
      operationTicket: _ticket('handoff_session'),
      traceId: _nextId('trace'),
    );
  }

  @override
  Future<OperationTicket> issueLocalOperationTicket({
    required String officeId,
    required String hostId,
    required String workContextId,
    required String action,
    String? grantId,
    String? intentId,
    String? handoffId,
  }) async {
    _failIfRequested();
    if (officeId.isEmpty || hostId.isEmpty || workContextId.isEmpty) {
      throw const AdapterException(
        'VALIDATION_FAILED',
        'Ticket scope is incomplete.',
      );
    }
    return _ticket(action);
  }

  @override
  Future<CloudGrantSummary> registerFolderGrant({
    required FolderGrant localGrant,
    required String ticketProof,
    required String idempotencyKey,
  }) async {
    if (failNextGrantRegistration) {
      failNextGrantRegistration = false;
      throw const AdapterException(
        'CLOUD_OFFLINE',
        'Grant registration acknowledgement is unavailable.',
        retryable: true,
      );
    }
    _failIfRequested();
    if (ticketProof.isEmpty || idempotencyKey.isEmpty) {
      throw const AdapterException(
        'VALIDATION_FAILED',
        'Ticket proof and idempotency key are required.',
      );
    }
    final existing = _grants[localGrant.grantId];
    if (existing != null) {
      return existing;
    }
    final grant = CloudGrantSummary(
      grantId: localGrant.grantId,
      officeId: localGrant.officeId,
      workContextId: localGrant.workContextId,
      hostId: localGrant.hostId,
      logicalRoot: localGrant.logicalRoot,
      operations: Set.unmodifiable(localGrant.operations),
      expiresAt: localGrant.expiresAt,
      state: FolderGrantState.active,
      version: 1,
    );
    _grants[grant.grantId] = grant;
    _emit(
      officeId: grant.officeId,
      aggregateType: 'local_grant',
      aggregateId: grant.grantId,
      aggregateVersion: grant.version,
      eventType: 'local_grant.created',
    );
    return grant;
  }

  @override
  Future<CloudGrantSummary> revokeFolderGrant({
    required CloudGrantSummary grant,
    required String reason,
    required String idempotencyKey,
  }) async {
    _failIfRequested();
    final current = _grants[grant.grantId];
    if (current == null) {
      throw const AdapterException('GRANT_REVOKED', 'Grant is unavailable.');
    }
    final revoked = CloudGrantSummary(
      grantId: current.grantId,
      officeId: current.officeId,
      workContextId: current.workContextId,
      hostId: current.hostId,
      logicalRoot: current.logicalRoot,
      operations: current.operations,
      expiresAt: current.expiresAt,
      state: FolderGrantState.revoked,
      version: current.version + 1,
    );
    _grants[grant.grantId] = revoked;
    _emit(
      officeId: revoked.officeId,
      aggregateType: 'local_grant',
      aggregateId: revoked.grantId,
      aggregateVersion: revoked.version,
      eventType: 'local_grant.revoked',
    );
    return revoked;
  }

  @override
  Future<List<CloudGrantSummary>> listFolderGrants({
    required String officeId,
    required String hostId,
    String? workContextId,
  }) async {
    _failIfRequested();
    return _grants.values
        .where(
          (grant) =>
              grant.officeId == officeId &&
              grant.hostId == hostId &&
              (workContextId == null || grant.workContextId == workContextId),
        )
        .toList(growable: false);
  }

  @override
  Future<WritebackIntent> createWritebackIntent({
    required String officeId,
    required String workContextId,
    required String grantId,
    required String baseRevision,
    required String changeSetHash,
    required String impactSummary,
    required String idempotencyKey,
  }) async {
    _failIfRequested();
    final grant = _grants[grantId];
    if (grant == null || grant.state != FolderGrantState.active) {
      throw const AdapterException('GRANT_REVOKED', 'Grant is not active.');
    }
    final intent = WritebackIntent(
      intentId: _nextId('intent'),
      officeId: officeId,
      workContextId: workContextId,
      grantId: grantId,
      baseRevision: baseRevision,
      changeSetHash: changeSetHash,
      state: WritebackState.draft,
      version: 1,
    );
    _intents[intent.intentId] = intent;
    return intent;
  }

  @override
  Future<WritebackIntent> registerWritebackPreview({
    required WritebackIntent intent,
    required WritebackPreview preview,
    required String idempotencyKey,
  }) async {
    _failIfRequested();
    final current = _intents[intent.intentId];
    if (current == null || current.version != intent.version) {
      throw const AdapterException(
        'VERSION_CONFLICT',
        'Writeback intent changed before preview registration.',
      );
    }
    final next = current.copyWith(
      state: WritebackState.previewReady,
      version: current.version + 1,
      previewId: preview.previewId,
      previewVersion: preview.version,
    );
    _intents[intent.intentId] = next;
    _emit(
      officeId: next.officeId,
      aggregateType: 'writeback',
      aggregateId: next.intentId,
      aggregateVersion: next.version,
      eventType: 'writeback.preview_ready',
    );
    return next;
  }

  @override
  Future<WritebackIntent> getWritebackIntent({
    required String officeId,
    required String intentId,
  }) async {
    _failIfRequested();
    final intent = _intents[intentId];
    if (intent == null || intent.officeId != officeId) {
      throw const AdapterException(
        'RESOURCE_NOT_FOUND',
        'Writeback intent is unavailable.',
      );
    }
    return intent;
  }

  @override
  Future<OperationTicket> issueApplyTicket({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required String idempotencyKey,
  }) async {
    _failIfRequested();
    final current = _intents[intent.intentId];
    if (current == null ||
        current.state != WritebackState.approved ||
        !grant.isActive ||
        current.previewId != preview.previewId ||
        current.previewVersion != preview.version) {
      throw const AdapterException(
        'BASELINE_CONFLICT',
        'Apply preconditions no longer match the approved preview.',
      );
    }
    return _ticket('apply_writeback');
  }

  @override
  Future<WritebackIntent> reportWritebackResult({
    required WritebackIntent intent,
    required LocalApplyResult result,
    required String operationId,
    required String idempotencyKey,
  }) async {
    resultReportCalls += 1;
    if (failNextResultReport) {
      failNextResultReport = false;
      throw const AdapterException(
        'LOCAL_HOST_OFFLINE',
        'Result acknowledgement is temporarily unavailable.',
        retryable: true,
      );
    }
    _failIfRequested();
    final current = _intents[intent.intentId];
    if (current == null) {
      throw const AdapterException(
        'RESOURCE_NOT_FOUND',
        'Writeback intent is unavailable.',
      );
    }
    final next = current.copyWith(
      state: result.result,
      version: current.version + 1,
    );
    _intents[intent.intentId] = next;
    _emit(
      officeId: next.officeId,
      aggregateType: 'writeback',
      aggregateId: next.intentId,
      aggregateVersion: next.version,
      eventType: 'writeback.${result.result.name}',
    );
    return next;
  }

  @override
  Stream<GaeaEvent> events({
    required String officeId,
    required int afterSequence,
  }) => _events.stream.where(
    (event) => event.officeId == officeId && event.sequence > afterSequence,
  );

  @override
  Future<void> acknowledgeEvents({
    required String officeId,
    required int sequence,
  }) async {
    if (sequence > lastAcknowledgedSequence) {
      lastAcknowledgedSequence = sequence;
    }
  }

  Future<void> close() => _events.close();

  OperationTicket _ticket(String action) => OperationTicket(
    opaqueValue: _nextId('ticket-$action'),
    action: action,
    expiresAt: _clock().add(const Duration(minutes: 5)),
    nonceRef: _nextId('nonce'),
  );

  void _emit({
    required String officeId,
    required String aggregateType,
    required String aggregateId,
    required int aggregateVersion,
    required String eventType,
  }) {
    _sequence += 1;
    _events.add(
      GaeaEvent(
        schemaVersion: 1,
        eventId: _nextId('event'),
        officeId: officeId,
        sequence: _sequence,
        aggregateType: aggregateType,
        aggregateId: aggregateId,
        aggregateVersion: aggregateVersion,
        eventType: eventType,
        occurredAt: _clock(),
        traceId: _nextId('trace'),
        payload: const <String, Object?>{},
      ),
    );
  }

  String _nextId(String prefix) {
    _idSequence += 1;
    return '$prefix-$_idSequence';
  }

  void _failIfRequested() {
    final code = nextFailureCode;
    if (code == null) {
      return;
    }
    nextFailureCode = null;
    throw AdapterException(code, 'Injected cloud contract failure: $code');
  }
}
