import 'package:gaea_neo_station_desktop/adapters/fake_cloud_adapter.dart';
import 'package:gaea_neo_station_desktop/adapters/fake_local_access_adapter.dart';
import 'package:gaea_neo_station_desktop/application/neo_station_coordinator.dart';
import 'package:gaea_neo_station_desktop/domain/models.dart';

final class TestFixture {
  TestFixture({
    DateTime? now,
    HostStatus? hostStatus,
    HandoffState handoffState = HandoffState.created,
    String handoffOfficeId = 'office-a',
  }) : now = now ?? DateTime.utc(2026, 8, 4, 10) {
    cloud = FakeCloudAdapter(clock: () => this.now);
    local = FakeLocalAccessAdapter(
      clock: () => this.now,
      hostStatus:
          hostStatus ??
          const HostStatus(
            hostId: 'host-a',
            platform: 'macos',
            serviceVersion: '0.1.0-test',
            protocolMajor: 1,
            protocolMinor: 0,
            capabilities: <String>[
              'folder.select',
              'folder.grant',
              'writeback.preview',
              'writeback.apply',
            ],
            signatureState: SignatureState.verified,
            health: HostHealth.healthy,
          ),
    );
    cloud.seedHandoff(
      HandoffPackage(
        handoffId: 'handoff-a',
        officeId: handoffOfficeId,
        officeName: 'Office A',
        workContextId: 'work-a',
        workTitle: 'Desktop continuation',
        materialRevision: 'revision-1',
        action: 'continue_on_desktop',
        requiredResources: const <String>['materials/specification'],
        expiresAt: handoffState == HandoffState.expired
            ? this.now.subtract(const Duration(minutes: 1))
            : this.now.add(const Duration(hours: 1)),
        state: handoffState,
        version: 1,
        capabilities: const <CapabilityAction>[
          CapabilityAction(
            action: 'handoff.claim',
            enabled: true,
            requiresConfirmation: true,
          ),
        ],
      ),
    );
    coordinator = NeoStationCoordinator(
      cloud: cloud,
      local: local,
      officeId: 'office-a',
      officeName: 'Office A',
      userId: 'user-a',
      desktopSessionId: 'desktop-session-a',
      clock: () => this.now,
      idGenerator: _nextId,
    );
  }

  final DateTime now;
  late final FakeCloudAdapter cloud;
  late final FakeLocalAccessAdapter local;
  late final NeoStationCoordinator coordinator;
  int _sequence = 0;

  String _nextId() {
    _sequence += 1;
    return 'test-id-$_sequence';
  }

  Future<MergedFolderGrant> createGrant() async {
    await coordinator.addFolderGrant(
      workContextId: 'work-a',
      operations: const <FolderOperation>{
        FolderOperation.read,
        FolderOperation.modify,
        FolderOperation.create,
      },
      expiresAt: now.add(const Duration(hours: 1)),
      foregroundIntent: ForegroundIntent.fromUserAction(),
    );
    return coordinator.snapshot.grants.single;
  }

  Future<void> prepareApprovedWriteback(MergedFolderGrant grant) async {
    await coordinator.prepareWriteback(
      grant: grant,
      baseRevision: 'revision-1',
      changeSetHash: 'change-set-hash',
      entries: <ChangeSetEntry>[
        ChangeSetEntry(
          logicalPath: 'reports/summary.md',
          operation: WritebackOperation.modify,
          mediaType: 'text/markdown',
          expectedBeforeHash: 'before-hash',
          content: const <int>[71, 65, 69, 65],
        ),
      ],
    );
    final intent = coordinator.snapshot.writebackIntent!;
    cloud.approveIntent(intent.intentId);
    await coordinator.refreshWritebackApproval();
  }

  Future<void> settleEvents() async {
    for (var attempt = 0; attempt < 20; attempt += 1) {
      await Future<void>.delayed(const Duration(milliseconds: 1));
      if (cloud.lastAcknowledgedSequence ==
          coordinator.snapshot.lastAcknowledgedSequence) {
        await Future<void>.delayed(const Duration(milliseconds: 1));
      }
    }
  }

  Future<void> dispose() async {
    await coordinator.dispose();
    await cloud.close();
  }
}
