import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../domain/contracts.dart';
import '../domain/models.dart';

final class HttpCloudAdapter implements CloudAdapter {
  HttpCloudAdapter({
    required this.baseUri,
    required this.bearerTokenProvider,
    http.Client? client,
    this.requestTimeout = const Duration(seconds: 15),
  }) : _client = client ?? http.Client();

  final Uri baseUri;
  final Future<String> Function() bearerTokenProvider;
  final Duration requestTimeout;
  final http.Client _client;
  final Map<String, WebSocketChannel> _eventChannels = {};

  @override
  Future<HandoffPackage> getHandoff({
    required String officeId,
    required String handoffId,
  }) async => _parseHandoff(
    await _request('GET', '/api/v1/offices/$officeId/handoffs/$handoffId'),
  );

  @override
  Future<ClaimResult> claimHandoff({
    required HandoffPackage handoff,
    required String desktopSessionId,
    required String hostId,
    required String idempotencyKey,
  }) async {
    final data = await _request(
      'POST',
      '/api/v1/offices/${handoff.officeId}/handoffs/${handoff.handoffId}/claim',
      idempotencyKey: idempotencyKey,
      expectedVersion: handoff.version,
      body: {
        'desktopSessionId': desktopSessionId,
        'hostId': hostId,
        'expectedVersion': handoff.version,
      },
    );
    return ClaimResult(
      handoff: _parseHandoff(_map(data, 'handoff')),
      operationTicket: _parseTicket(_map(data, 'operationTicket')),
      traceId: _string(data, 'traceId'),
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
  }) async => _parseTicket(
    await _request(
      'POST',
      '/api/v1/offices/$officeId/local-operation-tickets',
      idempotencyKey: _newIdempotencyKey(),
      body: {
        'hostId': hostId,
        'workContextId': workContextId,
        'action': action,
        'grantId': ?grantId,
        'intentId': ?intentId,
        'handoffId': ?handoffId,
      },
    ),
  );

  @override
  Future<CloudGrantSummary> registerFolderGrant({
    required FolderGrant localGrant,
    required String ticketProof,
    required String idempotencyKey,
  }) async => _parseGrant(
    await _request(
      'POST',
      '/api/v1/offices/${localGrant.officeId}/local-grants',
      idempotencyKey: idempotencyKey,
      body: {
        'grantId': localGrant.grantId,
        'hostId': localGrant.hostId,
        'workContextId': localGrant.workContextId,
        'logicalRoot': localGrant.logicalRoot,
        'operations': localGrant.operations.map((item) => item.name).toList(),
        'expiresAt': localGrant.expiresAt.toUtc().toIso8601String(),
        'localDigest': localGrant.localDigest,
        'ticketProof': ticketProof,
      },
    ),
  );

  @override
  Future<CloudGrantSummary> revokeFolderGrant({
    required CloudGrantSummary grant,
    required String reason,
    required String idempotencyKey,
  }) async => _parseGrant(
    await _request(
      'POST',
      '/api/v1/offices/${grant.officeId}/local-grants/${grant.grantId}/revoke',
      idempotencyKey: idempotencyKey,
      expectedVersion: grant.version,
      body: {'reason': reason, 'expectedVersion': grant.version},
    ),
  );

  @override
  Future<List<CloudGrantSummary>> listFolderGrants({
    required String officeId,
    required String hostId,
    String? workContextId,
  }) async {
    final query = <String, String>{
      'hostId': hostId,
      'workContextId': ?workContextId,
    };
    final data = await _request(
      'GET',
      '/api/v1/offices/$officeId/local-grants',
      query: query,
    );
    final values = _list(data, 'grants');
    return values.map((item) => _parseGrant(_asMap(item, 'grant'))).toList();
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
  }) async => _parseIntent(
    await _request(
      'POST',
      '/api/v1/offices/$officeId/writeback-intents',
      idempotencyKey: idempotencyKey,
      body: {
        'grantId': grantId,
        'workContextId': workContextId,
        'baseRevision': baseRevision,
        'changeSetHash': changeSetHash,
        'impactSummary': impactSummary,
      },
    ),
  );

  @override
  Future<WritebackIntent> registerWritebackPreview({
    required WritebackIntent intent,
    required WritebackPreview preview,
    required String idempotencyKey,
  }) async => _parseIntent(
    await _request(
      'POST',
      '/api/v1/offices/${intent.officeId}/writeback-intents/${intent.intentId}/preview',
      idempotencyKey: idempotencyKey,
      expectedVersion: intent.version,
      body: {
        'previewId': preview.previewId,
        'previewDigest': preview.previewDigest,
        'previewVersion': preview.version,
        'counts': {
          'created': preview.counts.created,
          'modified': preview.counts.modified,
          'moved': preview.counts.moved,
          'deleted': preview.counts.deleted,
        },
        'safeFileEntries': preview.entries
            .map(
              (entry) => {
                'logicalPath': entry.logicalPath,
                'operation': entry.operation.name,
                if (entry.beforeHash != null) 'beforeHash': entry.beforeHash,
                if (entry.afterHash != null) 'afterHash': entry.afterHash,
                'mediaType': entry.mediaType,
                'size': entry.size,
              },
            )
            .toList(),
      },
    ),
  );

  @override
  Future<WritebackIntent> getWritebackIntent({
    required String officeId,
    required String intentId,
  }) async => _parseIntent(
    await _request(
      'GET',
      '/api/v1/offices/$officeId/writeback-intents/$intentId',
    ),
  );

  @override
  Future<OperationTicket> issueApplyTicket({
    required WritebackIntent intent,
    required MergedFolderGrant grant,
    required WritebackPreview preview,
    required String idempotencyKey,
  }) async => _parseTicket(
    await _request(
      'POST',
      '/api/v1/offices/${intent.officeId}/writeback-intents/${intent.intentId}/apply-tickets',
      idempotencyKey: idempotencyKey,
      expectedVersion: intent.version,
      body: {
        'hostId': grant.local.hostId,
        'grantId': grant.local.grantId,
        'previewVersion': preview.version,
        'expectedVersion': intent.version,
      },
    ),
  );

  @override
  Future<WritebackIntent> reportWritebackResult({
    required WritebackIntent intent,
    required LocalApplyResult result,
    required String operationId,
    required String idempotencyKey,
  }) async => _parseIntent(
    await _request(
      'POST',
      '/api/v1/offices/${intent.officeId}/writeback-intents/${intent.intentId}/results',
      idempotencyKey: idempotencyKey,
      body: {
        'operationId': operationId,
        'result': result.result.name,
        'resultDigest': result.resultDigest,
        'safeSummary': result.safeSummary,
        'localAuditRef': result.localAuditRef,
      },
    ),
  );

  @override
  Stream<GaeaEvent> events({
    required String officeId,
    required int afterSequence,
  }) async* {
    final token = await bearerTokenProvider();
    final uri = _uri(
      '/api/v1/offices/$officeId/events',
      query: {'after': '$afterSequence'},
    ).replace(scheme: baseUri.scheme == 'https' ? 'wss' : 'ws');
    final channel = IOWebSocketChannel.connect(
      uri,
      headers: {'Authorization': 'Bearer $token'},
    );
    _eventChannels[officeId]?.sink.close();
    _eventChannels[officeId] = channel;
    await for (final message in channel.stream) {
      yield GaeaEvent.parse(message);
    }
  }

  @override
  Future<void> acknowledgeEvents({
    required String officeId,
    required int sequence,
  }) async {
    final channel = _eventChannels[officeId];
    if (channel == null) {
      return;
    }
    channel.sink.add(jsonEncode({'type': 'ack', 'sequence': sequence}));
  }

  Future<Map<String, Object?>> _request(
    String method,
    String path, {
    Map<String, String>? query,
    Map<String, Object?>? body,
    String? idempotencyKey,
    int? expectedVersion,
  }) async {
    final token = await bearerTokenProvider();
    final request = http.Request(method, _uri(path, query: query));
    request.headers.addAll({
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
      'Idempotency-Key': ?idempotencyKey,
      if (expectedVersion != null) 'If-Match': '"$expectedVersion"',
    });
    if (body != null) {
      request.body = jsonEncode(body);
    }
    late final http.StreamedResponse streamed;
    try {
      streamed = await _client.send(request).timeout(requestTimeout);
    } on http.ClientException catch (_) {
      throw const AdapterException(
        'CLOUD_OFFLINE',
        'The cloud control plane is unreachable.',
        retryable: true,
      );
    } on TimeoutException catch (_) {
      throw const AdapterException(
        'CLOUD_OFFLINE',
        'The cloud control plane did not respond in time.',
        retryable: true,
      );
    }
    final response = await http.Response.fromStream(streamed);
    late final Object? decoded;
    try {
      decoded = response.body.isEmpty
          ? <String, Object?>{}
          : jsonDecode(response.body);
    } on FormatException {
      throw const AdapterException(
        'CONTRACT_MISMATCH',
        'Cloud response is not valid JSON.',
      );
    }
    if (decoded is! Map<String, Object?>) {
      throw const AdapterException(
        'CONTRACT_MISMATCH',
        'Cloud response must be a JSON object.',
      );
    }
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw _parseError(decoded, response.statusCode);
    }
    final data = decoded['data'];
    if (data == null) {
      return decoded;
    }
    return _asMap(data, 'data');
  }

  AdapterException _parseError(Map<String, Object?> response, int statusCode) {
    final raw = response['error'];
    if (raw is! Map<String, Object?>) {
      return AdapterException(
        'HTTP_$statusCode',
        'Cloud request failed without a valid error contract.',
      );
    }
    return AdapterException(
      _optionalString(raw, 'code') ?? 'HTTP_$statusCode',
      _optionalString(raw, 'message') ?? 'Cloud request failed.',
      traceId: _optionalString(raw, 'traceId'),
      retryable: raw['retryable'] == true,
    );
  }

  Uri _uri(String path, {Map<String, String>? query}) {
    final prefix = baseUri.path.endsWith('/')
        ? baseUri.path.substring(0, baseUri.path.length - 1)
        : baseUri.path;
    return baseUri.replace(path: '$prefix$path', queryParameters: query);
  }

  Future<void> close() async {
    for (final channel in _eventChannels.values) {
      await channel.sink.close();
    }
    _eventChannels.clear();
    _client.close();
  }
}

HandoffPackage _parseHandoff(Map<String, Object?> data) => HandoffPackage(
  handoffId: _string(data, 'handoffId'),
  officeId: _string(data, 'officeId'),
  officeName: _optionalString(data, 'officeName') ?? 'Office',
  workContextId: _string(data, 'workContextId'),
  workTitle: _optionalString(data, 'workTitle') ?? 'WorkContext',
  materialRevision: _string(data, 'materialRevision'),
  action: _string(data, 'action'),
  requiredResources: _list(
    data,
    'requiredResources',
  ).whereType<String>().toList(growable: false),
  expiresAt: DateTime.parse(_string(data, 'expiresAt')).toUtc(),
  state: _handoffState(_string(data, 'state')),
  version: _integer(data, 'version'),
  capabilities: _list(data, 'capabilities')
      .map((item) => _parseCapability(_asMap(item, 'capability')))
      .toList(growable: false),
);

CapabilityAction _parseCapability(Map<String, Object?> data) =>
    CapabilityAction(
      action: _string(data, 'action'),
      enabled: data['enabled'] == true,
      requiresConfirmation: data['requiresConfirmation'] == true,
      disabledReasonCode: _optionalString(data, 'disabledReasonCode'),
    );

OperationTicket _parseTicket(Map<String, Object?> data) => OperationTicket(
  opaqueValue: _optionalString(data, 'opaqueValue') ?? _string(data, 'ticket'),
  action: _string(data, 'action'),
  expiresAt: DateTime.parse(_string(data, 'expiresAt')).toUtc(),
  nonceRef: _string(data, 'nonceRef'),
);

CloudGrantSummary _parseGrant(Map<String, Object?> data) => CloudGrantSummary(
  grantId: _string(data, 'grantId'),
  officeId: _string(data, 'officeId'),
  workContextId: _string(data, 'workContextId'),
  hostId: _string(data, 'hostId'),
  logicalRoot: _string(data, 'logicalRoot'),
  operations: _list(
    data,
    'operations',
  ).whereType<String>().map(_folderOperation).toSet(),
  expiresAt: DateTime.parse(_string(data, 'expiresAt')).toUtc(),
  state: _grantState(_string(data, 'state')),
  version: _integer(data, 'version'),
);

WritebackIntent _parseIntent(Map<String, Object?> data) => WritebackIntent(
  intentId: _string(data, 'intentId'),
  officeId: _string(data, 'officeId'),
  workContextId: _string(data, 'workContextId'),
  grantId: _string(data, 'grantId'),
  baseRevision: _string(data, 'baseRevision'),
  changeSetHash: _string(data, 'changeSetHash'),
  state: _writebackState(_string(data, 'state')),
  version: _integer(data, 'version'),
  previewId: _optionalString(data, 'previewId'),
  previewVersion: _optionalInteger(data, 'previewVersion'),
);

HandoffState _handoffState(String value) => switch (value) {
  'created' => HandoffState.created,
  'claimed' => HandoffState.claimed,
  'completed' => HandoffState.completed,
  'expired' => HandoffState.expired,
  _ => HandoffState.cancelled,
};

FolderGrantState _grantState(String value) => switch (value) {
  'pending' => FolderGrantState.pending,
  'active' => FolderGrantState.active,
  'revoked' => FolderGrantState.revoked,
  'expired' => FolderGrantState.expired,
  _ => FolderGrantState.invalid,
};

WritebackState _writebackState(String value) => switch (value) {
  'draft' => WritebackState.draft,
  'preview_ready' => WritebackState.previewReady,
  'approved' => WritebackState.approved,
  'applying' => WritebackState.applying,
  'succeeded' => WritebackState.succeeded,
  'conflict' => WritebackState.conflict,
  'failed' => WritebackState.failed,
  'cancelled' => WritebackState.cancelled,
  _ => WritebackState.unknown,
};

FolderOperation _folderOperation(String value) => switch (value) {
  'read' => FolderOperation.read,
  'modify' => FolderOperation.modify,
  'create' => FolderOperation.create,
  'move' => FolderOperation.move,
  'delete' => FolderOperation.delete,
  _ => throw const AdapterException(
    'CONTRACT_MISMATCH',
    'Cloud returned an unsupported folder operation.',
  ),
};

Map<String, Object?> _map(Map<String, Object?> value, String key) =>
    _asMap(value[key], key);

Map<String, Object?> _asMap(Object? value, String field) {
  if (value is! Map<String, Object?>) {
    throw AdapterException(
      'CONTRACT_MISMATCH',
      '$field must be a JSON object.',
    );
  }
  return value;
}

List<Object?> _list(Map<String, Object?> value, String key) {
  final field = value[key];
  if (field is! List<Object?>) {
    throw AdapterException('CONTRACT_MISMATCH', '$key must be a JSON array.');
  }
  return field;
}

String _string(Map<String, Object?> value, String key) {
  final field = value[key];
  if (field is! String || field.isEmpty) {
    throw AdapterException(
      'CONTRACT_MISMATCH',
      '$key must be a non-empty string.',
    );
  }
  return field;
}

String? _optionalString(Map<String, Object?> value, String key) {
  final field = value[key];
  return field is String && field.isNotEmpty ? field : null;
}

int _integer(Map<String, Object?> value, String key) {
  final field = value[key];
  if (field is! int) {
    throw AdapterException('CONTRACT_MISMATCH', '$key must be an integer.');
  }
  return field;
}

int? _optionalInteger(Map<String, Object?> value, String key) {
  final field = value[key];
  return field is int ? field : null;
}

int _idempotencySequence = 0;

String _newIdempotencyKey() {
  _idempotencySequence += 1;
  return '${DateTime.now().toUtc().microsecondsSinceEpoch}-$_idempotencySequence';
}
