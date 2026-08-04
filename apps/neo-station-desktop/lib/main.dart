import 'package:flutter/material.dart';

import 'adapters/fake_cloud_adapter.dart';
import 'adapters/fake_local_access_adapter.dart';
import 'application/neo_station_coordinator.dart';
import 'domain/models.dart';
import 'presentation/neo_station_app.dart';

void main() {
  final cloud = FakeCloudAdapter();
  cloud.seedHandoff(
    HandoffPackage(
      handoffId: 'handoff-demo',
      officeId: 'office-product',
      officeName: 'Product R&D Office',
      workContextId: 'work-neo-station',
      workTitle: 'GAEA AI Neo Station desktop handoff',
      materialRevision: 'sdd-v1.0',
      action: 'continue_on_desktop',
      requiredResources: const ['materials/desktop-sdd'],
      expiresAt: DateTime.now().toUtc().add(const Duration(hours: 1)),
      state: HandoffState.created,
      version: 1,
      capabilities: const [
        CapabilityAction(
          action: 'handoff.claim',
          enabled: true,
          requiresConfirmation: true,
        ),
      ],
    ),
  );
  final local = FakeLocalAccessAdapter(
    hostStatus: const HostStatus(
      hostId: 'host-contract-mock',
      platform: 'macos/windows contract fake',
      serviceVersion: '0.1.0-mock',
      protocolMajor: 1,
      protocolMinor: 0,
      capabilities: [
        'folder.select',
        'folder.grant',
        'folder.revoke',
        'writeback.preview',
        'writeback.apply',
        'audit.read',
      ],
      signatureState: SignatureState.verified,
      health: HostHealth.healthy,
    ),
  );
  final coordinator = NeoStationCoordinator(
    cloud: cloud,
    local: local,
    officeId: 'office-product',
    officeName: 'Product R&D Office',
    userId: 'user-contract-mock',
    desktopSessionId: 'desktop-contract-mock',
  );

  runApp(
    NeoStationApp(coordinator: coordinator, fakeCloud: cloud, fakeLocal: local),
  );
}
