import 'package:flutter_test/flutter_test.dart';
import 'package:gaea_neo_station_desktop/domain/models.dart';

void main() {
  group('logical references', () {
    test('reject absolute and traversal paths', () {
      for (final value in <String>[
        '/Users/example/private.txt',
        r'C:\Users\example\private.txt',
        r'\\server\share\private.txt',
        '../private.txt',
        r'reports\..\private.txt',
      ]) {
        expect(
          () => requireLogicalReference(value, field: 'resource'),
          throwsFormatException,
          reason: value,
        );
      }
    });

    test('accepts logical identifiers and relative logical paths', () {
      expect(
        requireLogicalReference('materials/specification', field: 'resource'),
        'materials/specification',
      );
      expect(
        requireLogicalReference('local-root:grant-1', field: 'resource'),
        'local-root:grant-1',
      );
    });
  });

  test('merged grants fail closed when either side differs', () {
    final local = FolderGrant(
      grantId: 'grant-1',
      officeId: 'office-a',
      workContextId: 'work-a',
      hostId: 'host-a',
      logicalRoot: 'local-root:grant-1',
      operations: const <FolderOperation>{FolderOperation.read},
      expiresAt: DateTime.utc(2026, 8, 5),
      state: FolderGrantState.active,
      localDigest: 'digest',
      version: 1,
    );
    final cloud = CloudGrantSummary(
      grantId: 'grant-1',
      officeId: 'office-a',
      workContextId: 'work-a',
      hostId: 'host-a',
      logicalRoot: 'local-root:grant-1',
      operations: const <FolderOperation>{FolderOperation.read},
      expiresAt: DateTime.utc(2026, 8, 5),
      state: FolderGrantState.revoked,
      version: 2,
    );

    expect(MergedFolderGrant(local: local, cloud: cloud).isActive, isFalse);
  });

  group('event envelope', () {
    test('parses a valid versioned event', () {
      final event = GaeaEvent.parse(<String, Object?>{
        'schemaVersion': 1,
        'eventId': 'event-1',
        'officeId': 'office-a',
        'sequence': 9,
        'aggregateType': 'writeback',
        'aggregateId': 'intent-1',
        'aggregateVersion': 3,
        'eventType': 'writeback.approved',
        'occurredAt': '2026-08-04T10:00:00Z',
        'traceId': 'trace-1',
        'payload': <String, Object?>{'previewVersion': 1},
      });

      expect(event.sequence, 9);
      expect(event.payload['previewVersion'], 1);
    });

    test('rejects malformed envelopes', () {
      expect(() => GaeaEvent.parse(<String, Object?>{}), throwsFormatException);
      expect(() => GaeaEvent.parse(<Object?>[]), throwsFormatException);
    });
  });
}
