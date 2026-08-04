import 'package:flutter_test/flutter_test.dart';
import 'package:gaea_neo_station_desktop/domain/models.dart';

import 'support/test_fixture.dart';

void main() {
  group('handoff and host policy', () {
    test('initializes only a healthy compatible signed host', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);

      await fixture.coordinator.initialize();

      expect(fixture.coordinator.snapshot.phase, ViewPhase.ready);
      expect(fixture.coordinator.snapshot.hostStatus?.canMutate, isTrue);
    });

    test('claims a current handoff for the active office once', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();

      await fixture.coordinator.openAndClaimHandoff('handoff-a');
      expect(fixture.coordinator.snapshot.handoff?.state, HandoffState.claimed);

      await fixture.coordinator.openAndClaimHandoff('handoff-a');
      expect(fixture.coordinator.snapshot.phase, ViewPhase.denied);
      expect(
        fixture.coordinator.snapshot.message,
        contains('expired, cancelled, or already claimed'),
      );
    });

    test('rejects expired and cross-office handoffs before claim', () async {
      final expired = TestFixture(handoffState: HandoffState.expired);
      addTearDown(expired.dispose);
      await expired.coordinator.initialize();
      await expired.coordinator.openAndClaimHandoff('handoff-a');
      expect(expired.coordinator.snapshot.phase, ViewPhase.denied);

      final crossOffice = TestFixture(handoffOfficeId: 'office-b');
      addTearDown(crossOffice.dispose);
      await crossOffice.coordinator.initialize();
      await crossOffice.coordinator.openAndClaimHandoff('handoff-a');
      expect(crossOffice.coordinator.snapshot.phase, ViewPhase.ready);
      expect(
        crossOffice.coordinator.snapshot.message,
        'Handoff is unavailable.',
      );
    });

    test('surfaces protocol mismatch and blocks mutations', () async {
      final fixture = TestFixture(
        hostStatus: const HostStatus(
          hostId: 'host-a',
          platform: 'windows',
          serviceVersion: '2.0.0-test',
          protocolMajor: 2,
          protocolMinor: 0,
          capabilities: <String>[],
          signatureState: SignatureState.verified,
          health: HostHealth.healthy,
        ),
      );
      addTearDown(fixture.dispose);

      await fixture.coordinator.initialize();
      expect(fixture.coordinator.snapshot.phase, ViewPhase.protocolMismatch);

      await fixture.coordinator.addFolderGrant(
        workContextId: 'work-a',
        operations: const <FolderOperation>{FolderOperation.read},
        expiresAt: fixture.now.add(const Duration(hours: 1)),
        foregroundIntent: ForegroundIntent.fromUserAction(),
      );
      expect(fixture.coordinator.snapshot.phase, ViewPhase.protocolMismatch);
    });
  });

  group('folder grants', () {
    test('requires local and cloud confirmation for an active grant', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();

      final grant = await fixture.createGrant();

      expect(grant.isActive, isTrue);
      expect(grant.local.operations, <FolderOperation>{
        FolderOperation.read,
        FolderOperation.modify,
        FolderOperation.create,
      });
      expect(grant.local.logicalRoot, startsWith('local-root:'));
      expect(
        fixture.coordinator.snapshot.auditRows.first.safeSummary,
        isNot(contains('/Users/')),
      );
    });

    test('selection cancellation creates no grant', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      fixture.local.cancelNextSelection = true;

      await fixture.coordinator.addFolderGrant(
        workContextId: 'work-a',
        operations: const <FolderOperation>{FolderOperation.read},
        expiresAt: fixture.now.add(const Duration(hours: 1)),
        foregroundIntent: ForegroundIntent.fromUserAction(),
      );

      expect(fixture.coordinator.snapshot.grants, isEmpty);
      expect(fixture.coordinator.snapshot.message, contains('cancelled'));
    });

    test(
      'refresh retains grants from every work context in the office',
      () async {
        final fixture = TestFixture();
        addTearDown(fixture.dispose);
        await fixture.coordinator.initialize();
        await fixture.createGrant();

        await fixture.coordinator.addFolderGrant(
          workContextId: 'work-b',
          operations: const <FolderOperation>{FolderOperation.read},
          expiresAt: fixture.now.add(const Duration(hours: 1)),
          foregroundIntent: ForegroundIntent.fromUserAction(),
        );

        expect(fixture.coordinator.snapshot.grants, hasLength(2));
        expect(
          fixture.coordinator.snapshot.grants
              .map((grant) => grant.local.workContextId)
              .toSet(),
          <String>{'work-a', 'work-b'},
        );
      },
    );

    test('cloud registration failure revokes the local grant', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      fixture.cloud.failNextGrantRegistration = true;

      await fixture.coordinator.addFolderGrant(
        workContextId: 'work-a',
        operations: const <FolderOperation>{FolderOperation.read},
        expiresAt: fixture.now.add(const Duration(hours: 1)),
        foregroundIntent: ForegroundIntent.fromUserAction(),
      );

      final localGrants = await fixture.local.listFolderGrants(
        officeId: 'office-a',
      );
      expect(localGrants.single.state, FolderGrantState.revoked);
      expect(fixture.coordinator.snapshot.phase, ViewPhase.offline);
    });

    test(
      'offline state denies new authority and office switch clears state',
      () async {
        final fixture = TestFixture();
        addTearDown(fixture.dispose);
        await fixture.coordinator.initialize();
        await fixture.createGrant();

        await fixture.coordinator.setCloudConnected(false);
        await fixture.coordinator.addFolderGrant(
          workContextId: 'work-a',
          operations: const <FolderOperation>{FolderOperation.read},
          expiresAt: fixture.now.add(const Duration(hours: 1)),
          foregroundIntent: ForegroundIntent.fromUserAction(),
        );
        expect(fixture.coordinator.snapshot.phase, ViewPhase.offline);

        await fixture.coordinator.switchOffice(
          officeId: 'office-b',
          officeName: 'Office B',
        );
        expect(fixture.coordinator.snapshot.officeId, 'office-b');
        expect(fixture.coordinator.snapshot.grants, isEmpty);
        expect(fixture.coordinator.snapshot.handoff, isNull);
      },
    );

    test('a revoked cloud half fails closed', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      final grant = await fixture.createGrant();

      fixture.cloud.setGrantState(
        grant.cloud.grantId,
        FolderGrantState.revoked,
      );
      await fixture.coordinator.refreshLocalState();

      expect(fixture.coordinator.snapshot.grants.single.isActive, isFalse);
    });

    test('a cloud-only grant is hidden and flagged for review', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      await fixture.cloud.registerFolderGrant(
        localGrant: FolderGrant(
          grantId: 'cloud-only',
          officeId: 'office-a',
          workContextId: 'work-a',
          hostId: 'host-a',
          logicalRoot: 'local-root:cloud-only',
          operations: const <FolderOperation>{FolderOperation.read},
          expiresAt: fixture.now.add(const Duration(hours: 1)),
          state: FolderGrantState.active,
          localDigest: 'digest',
          version: 1,
        ),
        ticketProof: 'proof',
        idempotencyKey: 'register-cloud-only',
      );

      await fixture.coordinator.refreshLocalState();

      expect(fixture.coordinator.snapshot.grants, isEmpty);
      expect(fixture.coordinator.snapshot.message, contains('fail-closed'));
    });
  });

  group('writeback', () {
    test('previews, approves, applies once, and confirms the result', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      final grant = await fixture.createGrant();

      await fixture.prepareApprovedWriteback(grant);
      expect(
        fixture.coordinator.snapshot.writebackIntent?.state,
        WritebackState.approved,
      );
      expect(fixture.coordinator.snapshot.preview?.counts.total, 1);

      await fixture.coordinator.applyWriteback(grant);

      expect(fixture.local.applyCalls, 1);
      expect(
        fixture.coordinator.snapshot.writebackIntent?.state,
        WritebackState.succeeded,
      );
      expect(fixture.coordinator.snapshot.phase, ViewPhase.ready);
    });

    test(
      'unknown local result is terminal and physical apply is not replayed',
      () async {
        final fixture = TestFixture();
        addTearDown(fixture.dispose);
        await fixture.coordinator.initialize();
        final grant = await fixture.createGrant();
        await fixture.prepareApprovedWriteback(grant);
        fixture.local.nextApplyResult = WritebackState.unknown;

        await fixture.coordinator.applyWriteback(grant);
        expect(fixture.local.applyCalls, 1);
        expect(
          fixture.coordinator.snapshot.phase,
          ViewPhase.localResultUnknown,
        );

        await fixture.coordinator.applyWriteback(grant);
        expect(fixture.local.applyCalls, 1);
        expect(fixture.coordinator.snapshot.phase, ViewPhase.conflict);
      },
    );

    test('preserves the local result when cloud confirmation fails', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      final grant = await fixture.createGrant();
      await fixture.prepareApprovedWriteback(grant);
      fixture.cloud.failNextResultReport = true;

      await fixture.coordinator.applyWriteback(grant);

      expect(fixture.local.applyCalls, 1);
      expect(fixture.cloud.resultReportCalls, 1);
      expect(
        fixture.coordinator.snapshot.message,
        contains('Do not apply again'),
      );
      expect(
        fixture.coordinator.snapshot.lastApplyResult?.result,
        WritebackState.succeeded,
      );
    });

    test('baseline conflict does not create or apply a preview', () async {
      final fixture = TestFixture();
      addTearDown(fixture.dispose);
      await fixture.coordinator.initialize();
      final grant = await fixture.createGrant();
      fixture.local.conflictNextPreview = true;

      await fixture.coordinator.prepareWriteback(
        grant: grant,
        baseRevision: 'revision-1',
        changeSetHash: 'change-set-hash',
        entries: <ChangeSetEntry>[
          ChangeSetEntry(
            logicalPath: 'reports/summary.md',
            operation: WritebackOperation.modify,
            mediaType: 'text/markdown',
          ),
        ],
      );

      expect(fixture.coordinator.snapshot.preview, isNull);
      expect(fixture.local.applyCalls, 0);
      expect(fixture.coordinator.snapshot.phase, ViewPhase.conflict);
      expect(fixture.coordinator.snapshot.message, contains('baseline'));
    });
  });

  test('serial event processing acknowledges every emitted sequence', () async {
    final fixture = TestFixture();
    addTearDown(fixture.dispose);
    await fixture.coordinator.initialize();

    await fixture.coordinator.openAndClaimHandoff('handoff-a');
    await fixture.createGrant();
    await fixture.settleEvents();

    expect(fixture.cloud.lastAcknowledgedSequence, greaterThanOrEqualTo(2));
    expect(
      fixture.coordinator.snapshot.lastAcknowledgedSequence,
      fixture.cloud.lastAcknowledgedSequence,
    );
    expect(fixture.coordinator.snapshot.phase, ViewPhase.ready);
  });
}
