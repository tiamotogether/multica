import 'dart:async';

import '../domain/contracts.dart';
import '../domain/models.dart';

final class NeoStationCoordinator {
  NeoStationCoordinator({
    required CloudAdapter cloud,
    required LocalAccessAdapter local,
    required String officeId,
    required String officeName,
    required String userId,
    required String desktopSessionId,
    DateTime Function()? clock,
    String Function()? idGenerator,
  }) : // Public parameter names intentionally avoid exposing private fields.
       // ignore: prefer_initializing_formals
       _cloud = cloud,
       // ignore: prefer_initializing_formals
       _local = local,
       // ignore: prefer_initializing_formals
       _userId = userId,
       // ignore: prefer_initializing_formals
       _desktopSessionId = desktopSessionId,
       _clock = clock ?? (() => DateTime.now().toUtc()),
       _idGenerator = idGenerator ?? _defaultId,
       _snapshot = DesktopSnapshot.initial(
         officeId: officeId,
         officeName: officeName,
       );

  final CloudAdapter _cloud;
  final LocalAccessAdapter _local;
  final String _userId;
  final String _desktopSessionId;
  final DateTime Function() _clock;
  final String Function() _idGenerator;
  final StreamController<DesktopSnapshot> _changes =
      StreamController<DesktopSnapshot>.broadcast();

  DesktopSnapshot _snapshot;
  StreamSubscription<GaeaEvent>? _eventSubscription;
  Future<void> _eventProcessing = Future<void>.value();
  bool _disposed = false;

  DesktopSnapshot get snapshot => _snapshot;
  Stream<DesktopSnapshot> get changes => _changes.stream;

  Future<void> initialize() async {
    await _guard(() async {
      final host = await _local.getHostStatus();
      final phase = host.protocolMajor == 1
          ? (host.health == HostHealth.offline
                ? ViewPhase.desktopServiceOffline
                : ViewPhase.refreshing)
          : ViewPhase.protocolMismatch;
      _emit(_snapshot.copyWith(hostStatus: host, phase: phase));
      if (phase == ViewPhase.protocolMismatch) {
        return;
      }
      await refreshLocalState();
      await _subscribeToEvents();
      _emit(_snapshot.copyWith(phase: ViewPhase.ready, clearMessage: true));
    });
  }

  Future<void> openAndClaimHandoff(String handoffId) async {
    await _guard(() async {
      _requireOnlineMutation();
      final host = _requireHealthyHost();
      _emit(_snapshot.copyWith(phase: ViewPhase.loading, clearMessage: true));
      final handoff = await _cloud.getHandoff(
        officeId: _snapshot.officeId,
        handoffId: handoffId,
      );
      if (handoff.officeId != _snapshot.officeId) {
        throw const AdapterException(
          'OFFICE_CONTEXT_REQUIRED',
          'The handoff belongs to another office and requires an explicit office switch.',
        );
      }
      if (handoff.state != HandoffState.created ||
          !handoff.expiresAt.isAfter(_clock())) {
        throw const AdapterException(
          'HANDOFF_NOT_CLAIMABLE',
          'The handoff is expired, cancelled, or already claimed.',
        );
      }
      final capability = handoff.capabilities
          .where((item) => item.action == 'handoff.claim')
          .firstOrNull;
      if (capability == null || !capability.enabled) {
        throw AdapterException(
          capability?.disabledReasonCode ?? 'POLICY_DENIED',
          'The current desktop session cannot claim this handoff.',
        );
      }
      final claim = await _cloud.claimHandoff(
        handoff: handoff,
        desktopSessionId: _desktopSessionId,
        hostId: host.hostId,
        idempotencyKey: _idGenerator(),
      );
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.ready,
          handoff: claim.handoff,
          traceId: claim.traceId,
          message: 'Handoff claimed. The original WorkContext is ready.',
        ),
      );
    });
  }

  Future<void> addFolderGrant({
    required String workContextId,
    required Set<FolderOperation> operations,
    required DateTime expiresAt,
    required ForegroundIntent foregroundIntent,
  }) async {
    await _guard(() async {
      _requireOnlineMutation();
      final host = _requireHealthyHost();
      if (!foregroundIntent.isFresh) {
        throw const AdapterException(
          'LOCAL_FOREGROUND_REQUIRED',
          'Folder selection must start from a current foreground user action.',
        );
      }
      if (operations.isEmpty ||
          operations.contains(FolderOperation.move) ||
          operations.contains(FolderOperation.delete)) {
        throw const AdapterException(
          'POLICY_DENIED',
          'At least one operation is required; move and delete remain disabled until policy is confirmed.',
        );
      }
      if (!expiresAt.isAfter(_clock())) {
        throw const AdapterException(
          'VALIDATION_FAILED',
          'Folder grants require an explicit future expiry.',
        );
      }

      _emit(_snapshot.copyWith(phase: ViewPhase.loading, clearMessage: true));
      final selectTicket = await _cloud.issueLocalOperationTicket(
        officeId: _snapshot.officeId,
        hostId: host.hostId,
        workContextId: workContextId,
        action: 'select_folder',
        handoffId: _snapshot.handoff?.handoffId,
      );
      final selection = await _local.selectFolder(
        officeId: _snapshot.officeId,
        workContextId: workContextId,
        ticket: selectTicket,
        foregroundIntent: foregroundIntent,
      );
      if (selection.cancelled) {
        _emit(
          _snapshot.copyWith(
            phase: ViewPhase.ready,
            message: 'Folder selection was cancelled. No grant was created.',
          ),
        );
        return;
      }
      final createTicket = await _cloud.issueLocalOperationTicket(
        officeId: _snapshot.officeId,
        hostId: host.hostId,
        workContextId: workContextId,
        action: 'create_folder_grant',
        handoffId: _snapshot.handoff?.handoffId,
      );
      final localGrant = await _local.createFolderGrant(
        officeId: _snapshot.officeId,
        workContextId: workContextId,
        userId: _userId,
        selection: selection,
        operations: operations,
        expiresAt: expiresAt,
        ticket: createTicket,
      );
      try {
        await _cloud.registerFolderGrant(
          localGrant: localGrant,
          ticketProof: createTicket.opaqueValue,
          idempotencyKey: _idGenerator(),
        );
      } catch (_) {
        await _local.revokeFolderGrant(
          officeId: _snapshot.officeId,
          grantId: localGrant.grantId,
          reason: 'cloud registration did not reach a confirmed state',
        );
        rethrow;
      }
      await refreshLocalState();
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.ready,
          message: 'Folder grant is active locally and in the control plane.',
        ),
      );
    });
  }

  Future<void> revokeGrant(MergedFolderGrant grant, String reason) async {
    await _guard(() async {
      await _local.revokeFolderGrant(
        officeId: _snapshot.officeId,
        grantId: grant.local.grantId,
        reason: reason,
      );
      if (_snapshot.cloudConnected) {
        await _cloud.revokeFolderGrant(
          grant: grant.cloud,
          reason: reason,
          idempotencyKey: _idGenerator(),
        );
      }
      await refreshLocalState();
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.ready,
          message: _snapshot.cloudConnected
              ? 'Grant revoked locally and in the control plane.'
              : 'Grant revoked locally. Cloud acknowledgement is pending.',
        ),
      );
    });
  }

  Future<void> prepareWriteback({
    required MergedFolderGrant grant,
    required String baseRevision,
    required String changeSetHash,
    required List<ChangeSetEntry> entries,
  }) async {
    await _guard(() async {
      _requireOnlineMutation();
      final host = _requireHealthyHost();
      if (!grant.isActive) {
        throw const AdapterException(
          'GRANT_REVOKED',
          'Both local and cloud grant state must be active.',
        );
      }
      if (entries.isEmpty) {
        throw const AdapterException(
          'VALIDATION_FAILED',
          'A writeback requires at least one change.',
        );
      }
      _emit(_snapshot.copyWith(phase: ViewPhase.loading, clearMessage: true));
      final intent = await _cloud.createWritebackIntent(
        officeId: _snapshot.officeId,
        workContextId: grant.local.workContextId,
        grantId: grant.local.grantId,
        baseRevision: baseRevision,
        changeSetHash: changeSetHash,
        impactSummary: '${entries.length} logical file changes',
        idempotencyKey: _idGenerator(),
      );
      final ticket = await _cloud.issueLocalOperationTicket(
        officeId: _snapshot.officeId,
        hostId: host.hostId,
        workContextId: grant.local.workContextId,
        action: 'prepare_writeback',
        grantId: grant.local.grantId,
        intentId: intent.intentId,
      );
      final preview = await _local.prepareWriteback(
        intent: intent,
        grant: grant,
        entries: entries,
        ticket: ticket,
      );
      try {
        final registered = await _cloud.registerWritebackPreview(
          intent: intent,
          preview: preview,
          idempotencyKey: _idGenerator(),
        );
        _emit(
          _snapshot.copyWith(
            phase: ViewPhase.ready,
            preview: preview,
            writebackIntent: registered,
            clearApplyResult: true,
            message: 'Preview ready. Source files are unchanged.',
          ),
        );
      } catch (_) {
        await _local.cancelLocalOperation(operationId: preview.operationId);
        rethrow;
      }
    });
  }

  Future<void> refreshWritebackApproval() async {
    final intent = _snapshot.writebackIntent;
    if (intent == null) {
      return;
    }
    await _guard(() async {
      final refreshed = await _cloud.getWritebackIntent(
        officeId: _snapshot.officeId,
        intentId: intent.intentId,
      );
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.ready,
          writebackIntent: refreshed,
          message: 'Writeback state refreshed: ${refreshed.state.name}.',
        ),
      );
    });
  }

  Future<void> applyWriteback(MergedFolderGrant grant) async {
    await _guard(() async {
      _requireOnlineMutation();
      _requireHealthyHost();
      final preview = _snapshot.preview;
      final currentIntent = _snapshot.writebackIntent;
      if (preview == null || currentIntent == null) {
        throw const AdapterException(
          'VALIDATION_FAILED',
          'Writeback preview is not available.',
        );
      }
      if (!grant.isActive) {
        throw const AdapterException(
          'GRANT_REVOKED',
          'Both local and cloud grant state must be active.',
        );
      }
      final intent = await _cloud.getWritebackIntent(
        officeId: _snapshot.officeId,
        intentId: currentIntent.intentId,
      );
      if (intent.state != WritebackState.approved ||
          intent.previewId != preview.previewId ||
          intent.previewVersion != preview.version) {
        throw const AdapterException(
          'BASELINE_CONFLICT',
          'Approved preview version does not match the local preview.',
        );
      }
      final ticket = await _cloud.issueApplyTicket(
        intent: intent,
        grant: grant,
        preview: preview,
        idempotencyKey: _idGenerator(),
      );
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.refreshing,
          writebackIntent: intent.copyWith(state: WritebackState.applying),
          message: 'Applying the approved preview once...',
        ),
      );
      final localResult = await _local.applyWriteback(
        intent: intent,
        grant: grant,
        preview: preview,
        ticket: ticket,
      );
      _emit(
        _snapshot.copyWith(
          phase: localResult.result == WritebackState.unknown
              ? ViewPhase.localResultUnknown
              : ViewPhase.refreshing,
          lastApplyResult: localResult,
          message: localResult.result == WritebackState.succeeded
              ? 'Local apply succeeded and is awaiting cloud confirmation.'
              : localResult.safeSummary,
        ),
      );
      try {
        final confirmed = await _cloud.reportWritebackResult(
          intent: intent,
          result: localResult,
          operationId: preview.operationId,
          idempotencyKey: _idGenerator(),
        );
        _emit(
          _snapshot.copyWith(
            phase: _phaseForWriteback(confirmed.state),
            writebackIntent: confirmed,
            message: confirmed.state == WritebackState.succeeded
                ? 'Writeback confirmed by the control plane.'
                : localResult.safeSummary,
          ),
        );
      } catch (_) {
        _emit(
          _snapshot.copyWith(
            phase: localResult.result == WritebackState.unknown
                ? ViewPhase.localResultUnknown
                : ViewPhase.refreshing,
            message:
                'The local result is recorded, but cloud confirmation is pending. Do not apply again.',
          ),
        );
      }
    });
  }

  Future<void> refreshLocalState() async {
    final host = _snapshot.hostStatus ?? await _local.getHostStatus();
    final localGrants = await _local.listFolderGrants(
      officeId: _snapshot.officeId,
    );
    final cloudGrants = _snapshot.cloudConnected
        ? await _cloud.listFolderGrants(
            officeId: _snapshot.officeId,
            hostId: host.hostId,
          )
        : const <CloudGrantSummary>[];
    final cloudById = {for (final grant in cloudGrants) grant.grantId: grant};
    final merged = <MergedFolderGrant>[];
    var unpaired = false;
    for (final localGrant in localGrants) {
      final cloudGrant = cloudById[localGrant.grantId];
      if (cloudGrant == null) {
        unpaired = true;
        continue;
      }
      merged.add(MergedFolderGrant(local: localGrant, cloud: cloudGrant));
    }
    unpaired = unpaired || merged.length != cloudGrants.length;
    final audit = await _local.getLocalAuditSummary(
      officeId: _snapshot.officeId,
    );
    const unpairedMessage =
        'An unpaired local/cloud grant is fail-closed and requires review or revocation.';
    _emit(
      _snapshot.copyWith(
        hostStatus: host,
        grants: List.unmodifiable(merged),
        auditRows: List.unmodifiable(audit),
        message: unpaired ? unpairedMessage : _snapshot.message,
        clearMessage: !unpaired && _snapshot.message == unpairedMessage,
      ),
    );
  }

  Future<void> setCloudConnected(bool connected) async {
    if (_snapshot.cloudConnected == connected) {
      return;
    }
    _emit(
      _snapshot.copyWith(
        cloudConnected: connected,
        phase: connected ? ViewPhase.reconnecting : ViewPhase.offline,
        message: connected
            ? 'Cloud connection restored. Reloading trusted state.'
            : 'Cloud is offline. New grants and writebacks are disabled.',
      ),
    );
    if (connected) {
      await refreshLocalState();
      await _subscribeToEvents();
      _emit(_snapshot.copyWith(phase: ViewPhase.ready));
    } else {
      await _eventSubscription?.cancel();
      _eventSubscription = null;
      await _eventProcessing;
    }
  }

  Future<void> switchOffice({
    required String officeId,
    required String officeName,
  }) async {
    await _eventSubscription?.cancel();
    _eventSubscription = null;
    await _eventProcessing;
    _emit(DesktopSnapshot.initial(officeId: officeId, officeName: officeName));
    await initialize();
  }

  Future<void> _subscribeToEvents() async {
    await _eventSubscription?.cancel();
    if (!_snapshot.cloudConnected) {
      return;
    }
    _eventSubscription = _cloud
        .events(
          officeId: _snapshot.officeId,
          afterSequence: _snapshot.lastAcknowledgedSequence,
        )
        .listen(
          _queueEvent,
          onError: (Object error, StackTrace stackTrace) {
            _emit(
              _snapshot.copyWith(
                phase: ViewPhase.reconnecting,
                message:
                    'Event stream disconnected. Snapshot is not real-time.',
              ),
            );
          },
        );
  }

  void _queueEvent(GaeaEvent event) {
    _eventProcessing = _eventProcessing
        .then((_) => _handleEvent(event))
        .onError((Object error, StackTrace stackTrace) {
          if (!_disposed) {
            _emit(
              _snapshot.copyWith(
                phase: ViewPhase.reconnecting,
                message: 'Event processing failed. Reloading is required.',
              ),
            );
          }
        });
  }

  Future<void> _handleEvent(GaeaEvent event) async {
    if (event.officeId != _snapshot.officeId ||
        event.sequence <= _snapshot.lastAcknowledgedSequence) {
      return;
    }
    if (event.sequence != _snapshot.lastAcknowledgedSequence + 1) {
      _emit(
        _snapshot.copyWith(
          phase: ViewPhase.reconnecting,
          message: 'Event sequence gap detected. Reloading current snapshots.',
        ),
      );
      await refreshLocalState();
      return;
    }
    if (event.eventType.startsWith('local_grant.') ||
        event.eventType.startsWith('writeback.')) {
      await refreshLocalState();
    }
    await _cloud.acknowledgeEvents(
      officeId: _snapshot.officeId,
      sequence: event.sequence,
    );
    _emit(
      _snapshot.copyWith(
        phase: ViewPhase.ready,
        lastAcknowledgedSequence: event.sequence,
      ),
    );
  }

  HostStatus _requireHealthyHost() {
    final host = _snapshot.hostStatus;
    if (host == null || !host.canMutate) {
      throw const AdapterException(
        'LOCAL_HOST_OFFLINE',
        'The signed Local Access service is not available.',
      );
    }
    if (host.protocolMajor != 1) {
      throw const AdapterException(
        'IPC_PROTOCOL_MISMATCH',
        'Local Access protocol major is incompatible.',
      );
    }
    return host;
  }

  void _requireOnlineMutation() {
    if (!_snapshot.cloudConnected) {
      throw const AdapterException(
        'CLOUD_OFFLINE',
        'Cloud connectivity is required for this operation.',
      );
    }
  }

  Future<void> _guard(Future<void> Function() action) async {
    try {
      await action();
    } on AdapterException catch (error) {
      _emit(
        _snapshot.copyWith(
          phase: _phaseForError(error.code),
          message: error.message,
          traceId: error.traceId,
        ),
      );
    } on FormatException catch (error) {
      _emit(
        _snapshot.copyWith(phase: ViewPhase.denied, message: error.message),
      );
    }
  }

  void _emit(DesktopSnapshot next) {
    if (_disposed) {
      return;
    }
    _snapshot = next;
    _changes.add(next);
  }

  Future<void> dispose() async {
    _disposed = true;
    await _eventSubscription?.cancel();
    await _eventProcessing;
    await _changes.close();
  }

  static int _defaultSequence = 0;

  static String _defaultId() {
    _defaultSequence += 1;
    return '${DateTime.now().toUtc().microsecondsSinceEpoch}-$_defaultSequence';
  }
}

ViewPhase _phaseForError(String code) {
  switch (code) {
    case 'CLOUD_OFFLINE':
      return ViewPhase.offline;
    case 'LOCAL_HOST_OFFLINE':
      return ViewPhase.desktopServiceOffline;
    case 'IPC_PROTOCOL_MISMATCH':
      return ViewPhase.protocolMismatch;
    case 'VERSION_CONFLICT':
    case 'BASELINE_CONFLICT':
    case 'LOCAL_BASELINE_CONFLICT':
      return ViewPhase.conflict;
    case 'LOCAL_RESULT_UNKNOWN':
      return ViewPhase.localResultUnknown;
    case 'OFFICE_ACCESS_DENIED':
    case 'OFFICE_CONTEXT_REQUIRED':
    case 'POLICY_DENIED':
    case 'GRANT_REVOKED':
    case 'IPC_CLIENT_UNTRUSTED':
    case 'LOCAL_GRANT_INACTIVE':
    case 'LOCAL_GRANT_NOT_FOUND':
    case 'LOCAL_OPERATION_DENIED':
    case 'LOCAL_PATH_OUTSIDE_GRANT':
    case 'LOCAL_TICKET_DENIED':
    case 'LOCAL_TICKET_EXPIRED':
    case 'HANDOFF_NOT_CLAIMABLE':
      return ViewPhase.denied;
    default:
      return ViewPhase.ready;
  }
}

ViewPhase _phaseForWriteback(WritebackState state) {
  switch (state) {
    case WritebackState.succeeded:
      return ViewPhase.ready;
    case WritebackState.conflict:
      return ViewPhase.conflict;
    case WritebackState.unknown:
      return ViewPhase.localResultUnknown;
    case WritebackState.failed:
      return ViewPhase.ready;
    default:
      return ViewPhase.refreshing;
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull {
    final iterator = this.iterator;
    return iterator.moveNext() ? iterator.current : null;
  }
}
