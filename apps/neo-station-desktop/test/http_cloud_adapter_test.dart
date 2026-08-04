import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:gaea_neo_station_desktop/adapters/http_cloud_adapter.dart';
import 'package:gaea_neo_station_desktop/domain/models.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  test('adds authorization and parses a defensive handoff response', () async {
    late http.Request captured;
    final adapter = HttpCloudAdapter(
      baseUri: Uri.parse('https://control.example.test/root'),
      bearerTokenProvider: () async => 'test-token',
      client: MockClient((request) async {
        captured = request;
        return http.Response(
          jsonEncode(<String, Object?>{
            'data': <String, Object?>{
              'handoffId': 'handoff-a',
              'officeId': 'office-a',
              'officeName': 'Office A',
              'workContextId': 'work-a',
              'workTitle': 'Desktop continuation',
              'materialRevision': 'revision-1',
              'action': 'continue_on_desktop',
              'requiredResources': <String>['materials/specification'],
              'expiresAt': '2026-08-05T10:00:00Z',
              'state': 'future_state',
              'version': 1,
              'capabilities': <Object?>[],
            },
          }),
          200,
          headers: <String, String>{'content-type': 'application/json'},
        );
      }),
    );
    addTearDown(adapter.close);

    final handoff = await adapter.getHandoff(
      officeId: 'office-a',
      handoffId: 'handoff-a',
    );

    expect(captured.headers['authorization'], 'Bearer test-token');
    expect(
      captured.url.path,
      '/root/api/v1/offices/office-a/handoffs/handoff-a',
    );
    expect(handoff.state, HandoffState.cancelled);
  });

  test('rejects null and non-array list fields', () async {
    final adapter = HttpCloudAdapter(
      baseUri: Uri.parse('https://control.example.test'),
      bearerTokenProvider: () async => 'test-token',
      client: MockClient(
        (_) async => http.Response(
          jsonEncode(<String, Object?>{
            'data': <String, Object?>{'grants': null},
          }),
          200,
        ),
      ),
    );
    addTearDown(adapter.close);

    expect(
      () => adapter.listFolderGrants(officeId: 'office-a', hostId: 'host-a'),
      throwsA(
        isA<AdapterException>().having(
          (error) => error.code,
          'code',
          'CONTRACT_MISMATCH',
        ),
      ),
    );
  });

  test(
    'maps the structured cloud error without exposing transport details',
    () async {
      final adapter = HttpCloudAdapter(
        baseUri: Uri.parse('https://control.example.test'),
        bearerTokenProvider: () async => 'test-token',
        client: MockClient(
          (_) async => http.Response(
            jsonEncode(<String, Object?>{
              'error': <String, Object?>{
                'code': 'VERSION_CONFLICT',
                'message': 'The resource changed.',
                'traceId': 'trace-safe',
                'retryable': false,
              },
            }),
            409,
          ),
        ),
      );
      addTearDown(adapter.close);

      await expectLater(
        adapter.getHandoff(officeId: 'office-a', handoffId: 'handoff-a'),
        throwsA(
          isA<AdapterException>()
              .having((error) => error.code, 'code', 'VERSION_CONFLICT')
              .having((error) => error.traceId, 'traceId', 'trace-safe')
              .having((error) => error.retryable, 'retryable', isFalse),
        ),
      );
    },
  );

  test('rejects a non-object response body', () async {
    final adapter = HttpCloudAdapter(
      baseUri: Uri.parse('https://control.example.test'),
      bearerTokenProvider: () async => 'test-token',
      client: MockClient((_) async => http.Response('[1,2,3]', 200)),
    );
    addTearDown(adapter.close);

    await expectLater(
      adapter.getHandoff(officeId: 'office-a', handoffId: 'handoff-a'),
      throwsA(
        isA<AdapterException>().having(
          (error) => error.code,
          'code',
          'CONTRACT_MISMATCH',
        ),
      ),
    );
  });

  test('maps invalid JSON to a safe contract error', () async {
    final adapter = HttpCloudAdapter(
      baseUri: Uri.parse('https://control.example.test'),
      bearerTokenProvider: () async => 'test-token',
      client: MockClient((_) async => http.Response('{invalid', 200)),
    );
    addTearDown(adapter.close);

    await expectLater(
      adapter.getHandoff(officeId: 'office-a', handoffId: 'handoff-a'),
      throwsA(
        isA<AdapterException>().having(
          (error) => error.code,
          'code',
          'CONTRACT_MISMATCH',
        ),
      ),
    );
  });

  test(
    'maps transport failure to an offline state without host details',
    () async {
      final adapter = HttpCloudAdapter(
        baseUri: Uri.parse('https://control.example.test'),
        bearerTokenProvider: () async => 'test-token',
        client: MockClient(
          (_) async => throw http.ClientException('secret network detail'),
        ),
      );
      addTearDown(adapter.close);

      await expectLater(
        adapter.getHandoff(officeId: 'office-a', handoffId: 'handoff-a'),
        throwsA(
          isA<AdapterException>()
              .having((error) => error.code, 'code', 'CLOUD_OFFLINE')
              .having(
                (error) => error.message,
                'message',
                isNot(contains('secret network detail')),
              ),
        ),
      );
    },
  );
}
