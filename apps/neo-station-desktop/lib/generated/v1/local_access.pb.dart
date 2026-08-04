// This is a generated file - do not edit.
//
// Generated from v1/local_access.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;
import 'package:protobuf/well_known_types/google/protobuf/timestamp.pb.dart'
    as $1;

import 'local_access.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'local_access.pbenum.dart';

class RequestMeta extends $pb.GeneratedMessage {
  factory RequestMeta({
    $core.int? protocolMajor,
    $core.int? protocolMinor,
    $core.String? ipcSessionTicket,
    $core.String? traceId,
    $core.String? requestId,
  }) {
    final result = create();
    if (protocolMajor != null) result.protocolMajor = protocolMajor;
    if (protocolMinor != null) result.protocolMinor = protocolMinor;
    if (ipcSessionTicket != null) result.ipcSessionTicket = ipcSessionTicket;
    if (traceId != null) result.traceId = traceId;
    if (requestId != null) result.requestId = requestId;
    return result;
  }

  RequestMeta._();

  factory RequestMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestMeta',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'protocolMajor',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'protocolMinor',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'ipcSessionTicket')
    ..aOS(4, _omitFieldNames ? '' : 'traceId')
    ..aOS(5, _omitFieldNames ? '' : 'requestId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestMeta copyWith(void Function(RequestMeta) updates) =>
      super.copyWith((message) => updates(message as RequestMeta))
          as RequestMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestMeta create() => RequestMeta._();
  @$core.override
  RequestMeta createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RequestMeta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestMeta>(create);
  static RequestMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolMajor => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolMajor($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolMajor() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolMajor() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get protocolMinor => $_getIZ(1);
  @$pb.TagNumber(2)
  set protocolMinor($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProtocolMinor() => $_has(1);
  @$pb.TagNumber(2)
  void clearProtocolMinor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get ipcSessionTicket => $_getSZ(2);
  @$pb.TagNumber(3)
  set ipcSessionTicket($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIpcSessionTicket() => $_has(2);
  @$pb.TagNumber(3)
  void clearIpcSessionTicket() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get traceId => $_getSZ(3);
  @$pb.TagNumber(4)
  set traceId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTraceId() => $_has(3);
  @$pb.TagNumber(4)
  void clearTraceId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get requestId => $_getSZ(4);
  @$pb.TagNumber(5)
  set requestId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRequestId() => $_has(4);
  @$pb.TagNumber(5)
  void clearRequestId() => $_clearField(5);
}

class ResponseMeta extends $pb.GeneratedMessage {
  factory ResponseMeta({
    $core.int? protocolMajor,
    $core.int? protocolMinor,
    $core.String? traceId,
    $core.String? requestId,
  }) {
    final result = create();
    if (protocolMajor != null) result.protocolMajor = protocolMajor;
    if (protocolMinor != null) result.protocolMinor = protocolMinor;
    if (traceId != null) result.traceId = traceId;
    if (requestId != null) result.requestId = requestId;
    return result;
  }

  ResponseMeta._();

  factory ResponseMeta.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResponseMeta.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResponseMeta',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'protocolMajor',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'protocolMinor',
        fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'traceId')
    ..aOS(4, _omitFieldNames ? '' : 'requestId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResponseMeta clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResponseMeta copyWith(void Function(ResponseMeta) updates) =>
      super.copyWith((message) => updates(message as ResponseMeta))
          as ResponseMeta;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResponseMeta create() => ResponseMeta._();
  @$core.override
  ResponseMeta createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ResponseMeta getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResponseMeta>(create);
  static ResponseMeta? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get protocolMajor => $_getIZ(0);
  @$pb.TagNumber(1)
  set protocolMajor($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasProtocolMajor() => $_has(0);
  @$pb.TagNumber(1)
  void clearProtocolMajor() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get protocolMinor => $_getIZ(1);
  @$pb.TagNumber(2)
  set protocolMinor($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasProtocolMinor() => $_has(1);
  @$pb.TagNumber(2)
  void clearProtocolMinor() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get traceId => $_getSZ(2);
  @$pb.TagNumber(3)
  set traceId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTraceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearTraceId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get requestId => $_getSZ(3);
  @$pb.TagNumber(4)
  set requestId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRequestId() => $_has(3);
  @$pb.TagNumber(4)
  void clearRequestId() => $_clearField(4);
}

class GetHostStatusRequest extends $pb.GeneratedMessage {
  factory GetHostStatusRequest({
    RequestMeta? meta,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    return result;
  }

  GetHostStatusRequest._();

  factory GetHostStatusRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHostStatusRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHostStatusRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHostStatusRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHostStatusRequest copyWith(void Function(GetHostStatusRequest) updates) =>
      super.copyWith((message) => updates(message as GetHostStatusRequest))
          as GetHostStatusRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHostStatusRequest create() => GetHostStatusRequest._();
  @$core.override
  GetHostStatusRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetHostStatusRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHostStatusRequest>(create);
  static GetHostStatusRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);
}

class GetHostStatusResponse extends $pb.GeneratedMessage {
  factory GetHostStatusResponse({
    ResponseMeta? meta,
    $core.String? hostId,
    Platform? platform,
    $core.String? serviceVersion,
    $core.int? protocolMajor,
    $core.int? protocolMinor,
    $core.Iterable<$core.String>? capabilities,
    SignatureState? signatureState,
    HostHealth? health,
    $1.Timestamp? lastAuditAt,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (hostId != null) result.hostId = hostId;
    if (platform != null) result.platform = platform;
    if (serviceVersion != null) result.serviceVersion = serviceVersion;
    if (protocolMajor != null) result.protocolMajor = protocolMajor;
    if (protocolMinor != null) result.protocolMinor = protocolMinor;
    if (capabilities != null) result.capabilities.addAll(capabilities);
    if (signatureState != null) result.signatureState = signatureState;
    if (health != null) result.health = health;
    if (lastAuditAt != null) result.lastAuditAt = lastAuditAt;
    return result;
  }

  GetHostStatusResponse._();

  factory GetHostStatusResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHostStatusResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHostStatusResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'hostId')
    ..aE<Platform>(3, _omitFieldNames ? '' : 'platform',
        enumValues: Platform.values)
    ..aOS(4, _omitFieldNames ? '' : 'serviceVersion')
    ..aI(5, _omitFieldNames ? '' : 'protocolMajor',
        fieldType: $pb.PbFieldType.OU3)
    ..aI(6, _omitFieldNames ? '' : 'protocolMinor',
        fieldType: $pb.PbFieldType.OU3)
    ..pPS(7, _omitFieldNames ? '' : 'capabilities')
    ..aE<SignatureState>(8, _omitFieldNames ? '' : 'signatureState',
        enumValues: SignatureState.values)
    ..aE<HostHealth>(9, _omitFieldNames ? '' : 'health',
        enumValues: HostHealth.values)
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'lastAuditAt',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHostStatusResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHostStatusResponse copyWith(
          void Function(GetHostStatusResponse) updates) =>
      super.copyWith((message) => updates(message as GetHostStatusResponse))
          as GetHostStatusResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHostStatusResponse create() => GetHostStatusResponse._();
  @$core.override
  GetHostStatusResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetHostStatusResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHostStatusResponse>(create);
  static GetHostStatusResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get hostId => $_getSZ(1);
  @$pb.TagNumber(2)
  set hostId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHostId() => $_has(1);
  @$pb.TagNumber(2)
  void clearHostId() => $_clearField(2);

  @$pb.TagNumber(3)
  Platform get platform => $_getN(2);
  @$pb.TagNumber(3)
  set platform(Platform value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasPlatform() => $_has(2);
  @$pb.TagNumber(3)
  void clearPlatform() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get serviceVersion => $_getSZ(3);
  @$pb.TagNumber(4)
  set serviceVersion($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasServiceVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearServiceVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get protocolMajor => $_getIZ(4);
  @$pb.TagNumber(5)
  set protocolMajor($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasProtocolMajor() => $_has(4);
  @$pb.TagNumber(5)
  void clearProtocolMajor() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get protocolMinor => $_getIZ(5);
  @$pb.TagNumber(6)
  set protocolMinor($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasProtocolMinor() => $_has(5);
  @$pb.TagNumber(6)
  void clearProtocolMinor() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<$core.String> get capabilities => $_getList(6);

  @$pb.TagNumber(8)
  SignatureState get signatureState => $_getN(7);
  @$pb.TagNumber(8)
  set signatureState(SignatureState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasSignatureState() => $_has(7);
  @$pb.TagNumber(8)
  void clearSignatureState() => $_clearField(8);

  @$pb.TagNumber(9)
  HostHealth get health => $_getN(8);
  @$pb.TagNumber(9)
  set health(HostHealth value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasHealth() => $_has(8);
  @$pb.TagNumber(9)
  void clearHealth() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.Timestamp get lastAuditAt => $_getN(9);
  @$pb.TagNumber(10)
  set lastAuditAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasLastAuditAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearLastAuditAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureLastAuditAt() => $_ensure(9);
}

class SelectFolderRequest extends $pb.GeneratedMessage {
  factory SelectFolderRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? workContextId,
    $core.String? operationTicket,
    $core.bool? foregroundUserAction,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (workContextId != null) result.workContextId = workContextId;
    if (operationTicket != null) result.operationTicket = operationTicket;
    if (foregroundUserAction != null)
      result.foregroundUserAction = foregroundUserAction;
    return result;
  }

  SelectFolderRequest._();

  factory SelectFolderRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SelectFolderRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SelectFolderRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'workContextId')
    ..aOS(4, _omitFieldNames ? '' : 'operationTicket')
    ..aOB(5, _omitFieldNames ? '' : 'foregroundUserAction')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SelectFolderRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SelectFolderRequest copyWith(void Function(SelectFolderRequest) updates) =>
      super.copyWith((message) => updates(message as SelectFolderRequest))
          as SelectFolderRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SelectFolderRequest create() => SelectFolderRequest._();
  @$core.override
  SelectFolderRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SelectFolderRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SelectFolderRequest>(create);
  static SelectFolderRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workContextId => $_getSZ(2);
  @$pb.TagNumber(3)
  set workContextId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkContextId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkContextId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get operationTicket => $_getSZ(3);
  @$pb.TagNumber(4)
  set operationTicket($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasOperationTicket() => $_has(3);
  @$pb.TagNumber(4)
  void clearOperationTicket() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.bool get foregroundUserAction => $_getBF(4);
  @$pb.TagNumber(5)
  set foregroundUserAction($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasForegroundUserAction() => $_has(4);
  @$pb.TagNumber(5)
  void clearForegroundUserAction() => $_clearField(5);
}

class SelectFolderResponse extends $pb.GeneratedMessage {
  factory SelectFolderResponse({
    ResponseMeta? meta,
    $core.bool? cancelled,
    $core.String? selectionToken,
    $core.String? displayName,
    $core.String? logicalRootHint,
    $core.String? volumeKind,
    $1.Timestamp? expiresAt,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (cancelled != null) result.cancelled = cancelled;
    if (selectionToken != null) result.selectionToken = selectionToken;
    if (displayName != null) result.displayName = displayName;
    if (logicalRootHint != null) result.logicalRootHint = logicalRootHint;
    if (volumeKind != null) result.volumeKind = volumeKind;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  SelectFolderResponse._();

  factory SelectFolderResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SelectFolderResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SelectFolderResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aOB(2, _omitFieldNames ? '' : 'cancelled')
    ..aOS(3, _omitFieldNames ? '' : 'selectionToken')
    ..aOS(4, _omitFieldNames ? '' : 'displayName')
    ..aOS(5, _omitFieldNames ? '' : 'logicalRootHint')
    ..aOS(6, _omitFieldNames ? '' : 'volumeKind')
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SelectFolderResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SelectFolderResponse copyWith(void Function(SelectFolderResponse) updates) =>
      super.copyWith((message) => updates(message as SelectFolderResponse))
          as SelectFolderResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SelectFolderResponse create() => SelectFolderResponse._();
  @$core.override
  SelectFolderResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static SelectFolderResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SelectFolderResponse>(create);
  static SelectFolderResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get cancelled => $_getBF(1);
  @$pb.TagNumber(2)
  set cancelled($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCancelled() => $_has(1);
  @$pb.TagNumber(2)
  void clearCancelled() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get selectionToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set selectionToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSelectionToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearSelectionToken() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get displayName => $_getSZ(3);
  @$pb.TagNumber(4)
  set displayName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDisplayName() => $_has(3);
  @$pb.TagNumber(4)
  void clearDisplayName() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get logicalRootHint => $_getSZ(4);
  @$pb.TagNumber(5)
  set logicalRootHint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLogicalRootHint() => $_has(4);
  @$pb.TagNumber(5)
  void clearLogicalRootHint() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get volumeKind => $_getSZ(5);
  @$pb.TagNumber(6)
  set volumeKind($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasVolumeKind() => $_has(5);
  @$pb.TagNumber(6)
  void clearVolumeKind() => $_clearField(6);

  @$pb.TagNumber(7)
  $1.Timestamp get expiresAt => $_getN(6);
  @$pb.TagNumber(7)
  set expiresAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureExpiresAt() => $_ensure(6);
}

class CreateFolderGrantRequest extends $pb.GeneratedMessage {
  factory CreateFolderGrantRequest({
    RequestMeta? meta,
    $core.String? selectionToken,
    $core.String? officeId,
    $core.String? workContextId,
    $core.String? userId,
    $core.Iterable<FolderOperation>? operations,
    $1.Timestamp? expiresAt,
    $core.String? operationTicket,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (selectionToken != null) result.selectionToken = selectionToken;
    if (officeId != null) result.officeId = officeId;
    if (workContextId != null) result.workContextId = workContextId;
    if (userId != null) result.userId = userId;
    if (operations != null) result.operations.addAll(operations);
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (operationTicket != null) result.operationTicket = operationTicket;
    return result;
  }

  CreateFolderGrantRequest._();

  factory CreateFolderGrantRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateFolderGrantRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateFolderGrantRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'selectionToken')
    ..aOS(3, _omitFieldNames ? '' : 'officeId')
    ..aOS(4, _omitFieldNames ? '' : 'workContextId')
    ..aOS(5, _omitFieldNames ? '' : 'userId')
    ..pc<FolderOperation>(
        6, _omitFieldNames ? '' : 'operations', $pb.PbFieldType.KE,
        valueOf: FolderOperation.valueOf,
        enumValues: FolderOperation.values,
        defaultEnumValue: FolderOperation.FOLDER_OPERATION_UNSPECIFIED)
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.create)
    ..aOS(8, _omitFieldNames ? '' : 'operationTicket')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFolderGrantRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFolderGrantRequest copyWith(
          void Function(CreateFolderGrantRequest) updates) =>
      super.copyWith((message) => updates(message as CreateFolderGrantRequest))
          as CreateFolderGrantRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateFolderGrantRequest create() => CreateFolderGrantRequest._();
  @$core.override
  CreateFolderGrantRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CreateFolderGrantRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateFolderGrantRequest>(create);
  static CreateFolderGrantRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get selectionToken => $_getSZ(1);
  @$pb.TagNumber(2)
  set selectionToken($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSelectionToken() => $_has(1);
  @$pb.TagNumber(2)
  void clearSelectionToken() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get officeId => $_getSZ(2);
  @$pb.TagNumber(3)
  set officeId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOfficeId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOfficeId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get workContextId => $_getSZ(3);
  @$pb.TagNumber(4)
  set workContextId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWorkContextId() => $_has(3);
  @$pb.TagNumber(4)
  void clearWorkContextId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get userId => $_getSZ(4);
  @$pb.TagNumber(5)
  set userId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasUserId() => $_has(4);
  @$pb.TagNumber(5)
  void clearUserId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<FolderOperation> get operations => $_getList(5);

  @$pb.TagNumber(7)
  $1.Timestamp get expiresAt => $_getN(6);
  @$pb.TagNumber(7)
  set expiresAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureExpiresAt() => $_ensure(6);

  @$pb.TagNumber(8)
  $core.String get operationTicket => $_getSZ(7);
  @$pb.TagNumber(8)
  set operationTicket($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOperationTicket() => $_has(7);
  @$pb.TagNumber(8)
  void clearOperationTicket() => $_clearField(8);
}

class FolderGrantSummary extends $pb.GeneratedMessage {
  factory FolderGrantSummary({
    $core.String? grantId,
    $core.String? officeId,
    $core.String? workContextId,
    $core.String? hostId,
    $core.String? logicalRoot,
    $core.Iterable<FolderOperation>? operations,
    $1.Timestamp? expiresAt,
    FolderGrantState? state,
    $core.String? localDigest,
    $fixnum.Int64? version,
  }) {
    final result = create();
    if (grantId != null) result.grantId = grantId;
    if (officeId != null) result.officeId = officeId;
    if (workContextId != null) result.workContextId = workContextId;
    if (hostId != null) result.hostId = hostId;
    if (logicalRoot != null) result.logicalRoot = logicalRoot;
    if (operations != null) result.operations.addAll(operations);
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (state != null) result.state = state;
    if (localDigest != null) result.localDigest = localDigest;
    if (version != null) result.version = version;
    return result;
  }

  FolderGrantSummary._();

  factory FolderGrantSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FolderGrantSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FolderGrantSummary',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'workContextId')
    ..aOS(4, _omitFieldNames ? '' : 'hostId')
    ..aOS(5, _omitFieldNames ? '' : 'logicalRoot')
    ..pc<FolderOperation>(
        6, _omitFieldNames ? '' : 'operations', $pb.PbFieldType.KE,
        valueOf: FolderOperation.valueOf,
        enumValues: FolderOperation.values,
        defaultEnumValue: FolderOperation.FOLDER_OPERATION_UNSPECIFIED)
    ..aOM<$1.Timestamp>(7, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $1.Timestamp.create)
    ..aE<FolderGrantState>(8, _omitFieldNames ? '' : 'state',
        enumValues: FolderGrantState.values)
    ..aOS(9, _omitFieldNames ? '' : 'localDigest')
    ..a<$fixnum.Int64>(
        10, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FolderGrantSummary clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FolderGrantSummary copyWith(void Function(FolderGrantSummary) updates) =>
      super.copyWith((message) => updates(message as FolderGrantSummary))
          as FolderGrantSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FolderGrantSummary create() => FolderGrantSummary._();
  @$core.override
  FolderGrantSummary createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static FolderGrantSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FolderGrantSummary>(create);
  static FolderGrantSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workContextId => $_getSZ(2);
  @$pb.TagNumber(3)
  set workContextId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkContextId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkContextId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get hostId => $_getSZ(3);
  @$pb.TagNumber(4)
  set hostId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasHostId() => $_has(3);
  @$pb.TagNumber(4)
  void clearHostId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get logicalRoot => $_getSZ(4);
  @$pb.TagNumber(5)
  set logicalRoot($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLogicalRoot() => $_has(4);
  @$pb.TagNumber(5)
  void clearLogicalRoot() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<FolderOperation> get operations => $_getList(5);

  @$pb.TagNumber(7)
  $1.Timestamp get expiresAt => $_getN(6);
  @$pb.TagNumber(7)
  set expiresAt($1.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $1.Timestamp ensureExpiresAt() => $_ensure(6);

  @$pb.TagNumber(8)
  FolderGrantState get state => $_getN(7);
  @$pb.TagNumber(8)
  set state(FolderGrantState value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasState() => $_has(7);
  @$pb.TagNumber(8)
  void clearState() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get localDigest => $_getSZ(8);
  @$pb.TagNumber(9)
  set localDigest($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasLocalDigest() => $_has(8);
  @$pb.TagNumber(9)
  void clearLocalDigest() => $_clearField(9);

  @$pb.TagNumber(10)
  $fixnum.Int64 get version => $_getI64(9);
  @$pb.TagNumber(10)
  set version($fixnum.Int64 value) => $_setInt64(9, value);
  @$pb.TagNumber(10)
  $core.bool hasVersion() => $_has(9);
  @$pb.TagNumber(10)
  void clearVersion() => $_clearField(10);
}

class CreateFolderGrantResponse extends $pb.GeneratedMessage {
  factory CreateFolderGrantResponse({
    ResponseMeta? meta,
    FolderGrantSummary? grant,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (grant != null) result.grant = grant;
    return result;
  }

  CreateFolderGrantResponse._();

  factory CreateFolderGrantResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateFolderGrantResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateFolderGrantResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aOM<FolderGrantSummary>(2, _omitFieldNames ? '' : 'grant',
        subBuilder: FolderGrantSummary.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFolderGrantResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateFolderGrantResponse copyWith(
          void Function(CreateFolderGrantResponse) updates) =>
      super.copyWith((message) => updates(message as CreateFolderGrantResponse))
          as CreateFolderGrantResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateFolderGrantResponse create() => CreateFolderGrantResponse._();
  @$core.override
  CreateFolderGrantResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CreateFolderGrantResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateFolderGrantResponse>(create);
  static CreateFolderGrantResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  FolderGrantSummary get grant => $_getN(1);
  @$pb.TagNumber(2)
  set grant(FolderGrantSummary value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGrant() => $_has(1);
  @$pb.TagNumber(2)
  void clearGrant() => $_clearField(2);
  @$pb.TagNumber(2)
  FolderGrantSummary ensureGrant() => $_ensure(1);
}

class ListFolderGrantsRequest extends $pb.GeneratedMessage {
  factory ListFolderGrantsRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? workContextId,
    $core.Iterable<FolderGrantState>? states,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (workContextId != null) result.workContextId = workContextId;
    if (states != null) result.states.addAll(states);
    return result;
  }

  ListFolderGrantsRequest._();

  factory ListFolderGrantsRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListFolderGrantsRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFolderGrantsRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'workContextId')
    ..pc<FolderGrantState>(
        4, _omitFieldNames ? '' : 'states', $pb.PbFieldType.KE,
        valueOf: FolderGrantState.valueOf,
        enumValues: FolderGrantState.values,
        defaultEnumValue: FolderGrantState.FOLDER_GRANT_STATE_UNSPECIFIED)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFolderGrantsRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFolderGrantsRequest copyWith(
          void Function(ListFolderGrantsRequest) updates) =>
      super.copyWith((message) => updates(message as ListFolderGrantsRequest))
          as ListFolderGrantsRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListFolderGrantsRequest create() => ListFolderGrantsRequest._();
  @$core.override
  ListFolderGrantsRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListFolderGrantsRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFolderGrantsRequest>(create);
  static ListFolderGrantsRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workContextId => $_getSZ(2);
  @$pb.TagNumber(3)
  set workContextId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkContextId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkContextId() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<FolderGrantState> get states => $_getList(3);
}

class ListFolderGrantsResponse extends $pb.GeneratedMessage {
  factory ListFolderGrantsResponse({
    ResponseMeta? meta,
    $core.Iterable<FolderGrantSummary>? grants,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (grants != null) result.grants.addAll(grants);
    return result;
  }

  ListFolderGrantsResponse._();

  factory ListFolderGrantsResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListFolderGrantsResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListFolderGrantsResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..pPM<FolderGrantSummary>(2, _omitFieldNames ? '' : 'grants',
        subBuilder: FolderGrantSummary.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFolderGrantsResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListFolderGrantsResponse copyWith(
          void Function(ListFolderGrantsResponse) updates) =>
      super.copyWith((message) => updates(message as ListFolderGrantsResponse))
          as ListFolderGrantsResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListFolderGrantsResponse create() => ListFolderGrantsResponse._();
  @$core.override
  ListFolderGrantsResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ListFolderGrantsResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListFolderGrantsResponse>(create);
  static ListFolderGrantsResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<FolderGrantSummary> get grants => $_getList(1);
}

class RevokeFolderGrantRequest extends $pb.GeneratedMessage {
  factory RevokeFolderGrantRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? grantId,
    $core.String? reason,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (grantId != null) result.grantId = grantId;
    if (reason != null) result.reason = reason;
    return result;
  }

  RevokeFolderGrantRequest._();

  factory RevokeFolderGrantRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RevokeFolderGrantRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeFolderGrantRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'grantId')
    ..aOS(4, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeFolderGrantRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeFolderGrantRequest copyWith(
          void Function(RevokeFolderGrantRequest) updates) =>
      super.copyWith((message) => updates(message as RevokeFolderGrantRequest))
          as RevokeFolderGrantRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeFolderGrantRequest create() => RevokeFolderGrantRequest._();
  @$core.override
  RevokeFolderGrantRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RevokeFolderGrantRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeFolderGrantRequest>(create);
  static RevokeFolderGrantRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get grantId => $_getSZ(2);
  @$pb.TagNumber(3)
  set grantId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasGrantId() => $_has(2);
  @$pb.TagNumber(3)
  void clearGrantId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get reason => $_getSZ(3);
  @$pb.TagNumber(4)
  set reason($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReason() => $_has(3);
  @$pb.TagNumber(4)
  void clearReason() => $_clearField(4);
}

class RevokeFolderGrantResponse extends $pb.GeneratedMessage {
  factory RevokeFolderGrantResponse({
    ResponseMeta? meta,
    FolderGrantState? state,
    $1.Timestamp? revokedAt,
    $core.String? localAuditRef,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (state != null) result.state = state;
    if (revokedAt != null) result.revokedAt = revokedAt;
    if (localAuditRef != null) result.localAuditRef = localAuditRef;
    return result;
  }

  RevokeFolderGrantResponse._();

  factory RevokeFolderGrantResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RevokeFolderGrantResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RevokeFolderGrantResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aE<FolderGrantState>(2, _omitFieldNames ? '' : 'state',
        enumValues: FolderGrantState.values)
    ..aOM<$1.Timestamp>(3, _omitFieldNames ? '' : 'revokedAt',
        subBuilder: $1.Timestamp.create)
    ..aOS(4, _omitFieldNames ? '' : 'localAuditRef')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeFolderGrantResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RevokeFolderGrantResponse copyWith(
          void Function(RevokeFolderGrantResponse) updates) =>
      super.copyWith((message) => updates(message as RevokeFolderGrantResponse))
          as RevokeFolderGrantResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RevokeFolderGrantResponse create() => RevokeFolderGrantResponse._();
  @$core.override
  RevokeFolderGrantResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static RevokeFolderGrantResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RevokeFolderGrantResponse>(create);
  static RevokeFolderGrantResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  FolderGrantState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(FolderGrantState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $1.Timestamp get revokedAt => $_getN(2);
  @$pb.TagNumber(3)
  set revokedAt($1.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRevokedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearRevokedAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.Timestamp ensureRevokedAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get localAuditRef => $_getSZ(3);
  @$pb.TagNumber(4)
  set localAuditRef($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLocalAuditRef() => $_has(3);
  @$pb.TagNumber(4)
  void clearLocalAuditRef() => $_clearField(4);
}

class ChangeSetEntry extends $pb.GeneratedMessage {
  factory ChangeSetEntry({
    $core.String? logicalPath,
    WritebackOperation? operation,
    $core.String? fromLogicalPath,
    $core.String? expectedBeforeHash,
    $core.List<$core.int>? content,
    $core.String? mediaType,
  }) {
    final result = create();
    if (logicalPath != null) result.logicalPath = logicalPath;
    if (operation != null) result.operation = operation;
    if (fromLogicalPath != null) result.fromLogicalPath = fromLogicalPath;
    if (expectedBeforeHash != null)
      result.expectedBeforeHash = expectedBeforeHash;
    if (content != null) result.content = content;
    if (mediaType != null) result.mediaType = mediaType;
    return result;
  }

  ChangeSetEntry._();

  factory ChangeSetEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ChangeSetEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ChangeSetEntry',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'logicalPath')
    ..aE<WritebackOperation>(2, _omitFieldNames ? '' : 'operation',
        enumValues: WritebackOperation.values)
    ..aOS(3, _omitFieldNames ? '' : 'fromLogicalPath')
    ..aOS(4, _omitFieldNames ? '' : 'expectedBeforeHash')
    ..a<$core.List<$core.int>>(
        5, _omitFieldNames ? '' : 'content', $pb.PbFieldType.OY)
    ..aOS(6, _omitFieldNames ? '' : 'mediaType')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeSetEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ChangeSetEntry copyWith(void Function(ChangeSetEntry) updates) =>
      super.copyWith((message) => updates(message as ChangeSetEntry))
          as ChangeSetEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ChangeSetEntry create() => ChangeSetEntry._();
  @$core.override
  ChangeSetEntry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ChangeSetEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ChangeSetEntry>(create);
  static ChangeSetEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get logicalPath => $_getSZ(0);
  @$pb.TagNumber(1)
  set logicalPath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLogicalPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearLogicalPath() => $_clearField(1);

  @$pb.TagNumber(2)
  WritebackOperation get operation => $_getN(1);
  @$pb.TagNumber(2)
  set operation(WritebackOperation value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOperation() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperation() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fromLogicalPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set fromLogicalPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromLogicalPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromLogicalPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get expectedBeforeHash => $_getSZ(3);
  @$pb.TagNumber(4)
  set expectedBeforeHash($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasExpectedBeforeHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpectedBeforeHash() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.List<$core.int> get content => $_getN(4);
  @$pb.TagNumber(5)
  set content($core.List<$core.int> value) => $_setBytes(4, value);
  @$pb.TagNumber(5)
  $core.bool hasContent() => $_has(4);
  @$pb.TagNumber(5)
  void clearContent() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get mediaType => $_getSZ(5);
  @$pb.TagNumber(6)
  set mediaType($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMediaType() => $_has(5);
  @$pb.TagNumber(6)
  void clearMediaType() => $_clearField(6);
}

class PrepareWritebackRequest extends $pb.GeneratedMessage {
  factory PrepareWritebackRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? intentId,
    $core.String? grantId,
    $core.String? baseRevision,
    $core.String? changeSetHash,
    $core.Iterable<ChangeSetEntry>? entries,
    $core.String? operationTicket,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (intentId != null) result.intentId = intentId;
    if (grantId != null) result.grantId = grantId;
    if (baseRevision != null) result.baseRevision = baseRevision;
    if (changeSetHash != null) result.changeSetHash = changeSetHash;
    if (entries != null) result.entries.addAll(entries);
    if (operationTicket != null) result.operationTicket = operationTicket;
    return result;
  }

  PrepareWritebackRequest._();

  factory PrepareWritebackRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PrepareWritebackRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrepareWritebackRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'intentId')
    ..aOS(4, _omitFieldNames ? '' : 'grantId')
    ..aOS(5, _omitFieldNames ? '' : 'baseRevision')
    ..aOS(6, _omitFieldNames ? '' : 'changeSetHash')
    ..pPM<ChangeSetEntry>(7, _omitFieldNames ? '' : 'entries',
        subBuilder: ChangeSetEntry.create)
    ..aOS(8, _omitFieldNames ? '' : 'operationTicket')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareWritebackRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareWritebackRequest copyWith(
          void Function(PrepareWritebackRequest) updates) =>
      super.copyWith((message) => updates(message as PrepareWritebackRequest))
          as PrepareWritebackRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PrepareWritebackRequest create() => PrepareWritebackRequest._();
  @$core.override
  PrepareWritebackRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PrepareWritebackRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrepareWritebackRequest>(create);
  static PrepareWritebackRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get intentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set intentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIntentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearIntentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get grantId => $_getSZ(3);
  @$pb.TagNumber(4)
  set grantId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGrantId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGrantId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get baseRevision => $_getSZ(4);
  @$pb.TagNumber(5)
  set baseRevision($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasBaseRevision() => $_has(4);
  @$pb.TagNumber(5)
  void clearBaseRevision() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get changeSetHash => $_getSZ(5);
  @$pb.TagNumber(6)
  set changeSetHash($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasChangeSetHash() => $_has(5);
  @$pb.TagNumber(6)
  void clearChangeSetHash() => $_clearField(6);

  @$pb.TagNumber(7)
  $pb.PbList<ChangeSetEntry> get entries => $_getList(6);

  @$pb.TagNumber(8)
  $core.String get operationTicket => $_getSZ(7);
  @$pb.TagNumber(8)
  set operationTicket($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOperationTicket() => $_has(7);
  @$pb.TagNumber(8)
  void clearOperationTicket() => $_clearField(8);
}

class WritebackCounts extends $pb.GeneratedMessage {
  factory WritebackCounts({
    $core.int? created,
    $core.int? modified,
    $core.int? moved,
    $core.int? deleted,
  }) {
    final result = create();
    if (created != null) result.created = created;
    if (modified != null) result.modified = modified;
    if (moved != null) result.moved = moved;
    if (deleted != null) result.deleted = deleted;
    return result;
  }

  WritebackCounts._();

  factory WritebackCounts.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WritebackCounts.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WritebackCounts',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aI(1, _omitFieldNames ? '' : 'created', fieldType: $pb.PbFieldType.OU3)
    ..aI(2, _omitFieldNames ? '' : 'modified', fieldType: $pb.PbFieldType.OU3)
    ..aI(3, _omitFieldNames ? '' : 'moved', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'deleted', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritebackCounts clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritebackCounts copyWith(void Function(WritebackCounts) updates) =>
      super.copyWith((message) => updates(message as WritebackCounts))
          as WritebackCounts;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WritebackCounts create() => WritebackCounts._();
  @$core.override
  WritebackCounts createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static WritebackCounts getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WritebackCounts>(create);
  static WritebackCounts? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get created => $_getIZ(0);
  @$pb.TagNumber(1)
  set created($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCreated() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreated() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get modified => $_getIZ(1);
  @$pb.TagNumber(2)
  set modified($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasModified() => $_has(1);
  @$pb.TagNumber(2)
  void clearModified() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get moved => $_getIZ(2);
  @$pb.TagNumber(3)
  set moved($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMoved() => $_has(2);
  @$pb.TagNumber(3)
  void clearMoved() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get deleted => $_getIZ(3);
  @$pb.TagNumber(4)
  set deleted($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeleted() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeleted() => $_clearField(4);
}

class WritebackPreviewEntry extends $pb.GeneratedMessage {
  factory WritebackPreviewEntry({
    $core.String? logicalPath,
    WritebackOperation? operation,
    $core.String? fromLogicalPath,
    $core.String? beforeHash,
    $core.String? afterHash,
    $core.String? mediaType,
    $fixnum.Int64? size,
    $core.String? textDiff,
    $core.String? diffRef,
  }) {
    final result = create();
    if (logicalPath != null) result.logicalPath = logicalPath;
    if (operation != null) result.operation = operation;
    if (fromLogicalPath != null) result.fromLogicalPath = fromLogicalPath;
    if (beforeHash != null) result.beforeHash = beforeHash;
    if (afterHash != null) result.afterHash = afterHash;
    if (mediaType != null) result.mediaType = mediaType;
    if (size != null) result.size = size;
    if (textDiff != null) result.textDiff = textDiff;
    if (diffRef != null) result.diffRef = diffRef;
    return result;
  }

  WritebackPreviewEntry._();

  factory WritebackPreviewEntry.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory WritebackPreviewEntry.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WritebackPreviewEntry',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'logicalPath')
    ..aE<WritebackOperation>(2, _omitFieldNames ? '' : 'operation',
        enumValues: WritebackOperation.values)
    ..aOS(3, _omitFieldNames ? '' : 'fromLogicalPath')
    ..aOS(4, _omitFieldNames ? '' : 'beforeHash')
    ..aOS(5, _omitFieldNames ? '' : 'afterHash')
    ..aOS(6, _omitFieldNames ? '' : 'mediaType')
    ..aInt64(7, _omitFieldNames ? '' : 'size')
    ..aOS(8, _omitFieldNames ? '' : 'textDiff')
    ..aOS(9, _omitFieldNames ? '' : 'diffRef')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritebackPreviewEntry clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WritebackPreviewEntry copyWith(
          void Function(WritebackPreviewEntry) updates) =>
      super.copyWith((message) => updates(message as WritebackPreviewEntry))
          as WritebackPreviewEntry;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static WritebackPreviewEntry create() => WritebackPreviewEntry._();
  @$core.override
  WritebackPreviewEntry createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static WritebackPreviewEntry getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<WritebackPreviewEntry>(create);
  static WritebackPreviewEntry? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get logicalPath => $_getSZ(0);
  @$pb.TagNumber(1)
  set logicalPath($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLogicalPath() => $_has(0);
  @$pb.TagNumber(1)
  void clearLogicalPath() => $_clearField(1);

  @$pb.TagNumber(2)
  WritebackOperation get operation => $_getN(1);
  @$pb.TagNumber(2)
  set operation(WritebackOperation value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOperation() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperation() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fromLogicalPath => $_getSZ(2);
  @$pb.TagNumber(3)
  set fromLogicalPath($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromLogicalPath() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromLogicalPath() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get beforeHash => $_getSZ(3);
  @$pb.TagNumber(4)
  set beforeHash($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasBeforeHash() => $_has(3);
  @$pb.TagNumber(4)
  void clearBeforeHash() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get afterHash => $_getSZ(4);
  @$pb.TagNumber(5)
  set afterHash($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasAfterHash() => $_has(4);
  @$pb.TagNumber(5)
  void clearAfterHash() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get mediaType => $_getSZ(5);
  @$pb.TagNumber(6)
  set mediaType($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasMediaType() => $_has(5);
  @$pb.TagNumber(6)
  void clearMediaType() => $_clearField(6);

  @$pb.TagNumber(7)
  $fixnum.Int64 get size => $_getI64(6);
  @$pb.TagNumber(7)
  set size($fixnum.Int64 value) => $_setInt64(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSize() => $_has(6);
  @$pb.TagNumber(7)
  void clearSize() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get textDiff => $_getSZ(7);
  @$pb.TagNumber(8)
  set textDiff($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTextDiff() => $_has(7);
  @$pb.TagNumber(8)
  void clearTextDiff() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get diffRef => $_getSZ(8);
  @$pb.TagNumber(9)
  set diffRef($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDiffRef() => $_has(8);
  @$pb.TagNumber(9)
  void clearDiffRef() => $_clearField(9);
}

class PrepareWritebackResponse extends $pb.GeneratedMessage {
  factory PrepareWritebackResponse({
    ResponseMeta? meta,
    $core.String? previewId,
    $core.String? previewDigest,
    $fixnum.Int64? version,
    WritebackCounts? counts,
    $core.Iterable<WritebackPreviewEntry>? firstPage,
    $core.String? nextCursor,
    $core.String? operationId,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (previewId != null) result.previewId = previewId;
    if (previewDigest != null) result.previewDigest = previewDigest;
    if (version != null) result.version = version;
    if (counts != null) result.counts = counts;
    if (firstPage != null) result.firstPage.addAll(firstPage);
    if (nextCursor != null) result.nextCursor = nextCursor;
    if (operationId != null) result.operationId = operationId;
    return result;
  }

  PrepareWritebackResponse._();

  factory PrepareWritebackResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PrepareWritebackResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrepareWritebackResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'previewId')
    ..aOS(3, _omitFieldNames ? '' : 'previewDigest')
    ..a<$fixnum.Int64>(4, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<WritebackCounts>(5, _omitFieldNames ? '' : 'counts',
        subBuilder: WritebackCounts.create)
    ..pPM<WritebackPreviewEntry>(6, _omitFieldNames ? '' : 'firstPage',
        subBuilder: WritebackPreviewEntry.create)
    ..aOS(7, _omitFieldNames ? '' : 'nextCursor')
    ..aOS(8, _omitFieldNames ? '' : 'operationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareWritebackResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrepareWritebackResponse copyWith(
          void Function(PrepareWritebackResponse) updates) =>
      super.copyWith((message) => updates(message as PrepareWritebackResponse))
          as PrepareWritebackResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PrepareWritebackResponse create() => PrepareWritebackResponse._();
  @$core.override
  PrepareWritebackResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static PrepareWritebackResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrepareWritebackResponse>(create);
  static PrepareWritebackResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get previewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set previewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreviewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreviewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get previewDigest => $_getSZ(2);
  @$pb.TagNumber(3)
  set previewDigest($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasPreviewDigest() => $_has(2);
  @$pb.TagNumber(3)
  void clearPreviewDigest() => $_clearField(3);

  @$pb.TagNumber(4)
  $fixnum.Int64 get version => $_getI64(3);
  @$pb.TagNumber(4)
  set version($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  WritebackCounts get counts => $_getN(4);
  @$pb.TagNumber(5)
  set counts(WritebackCounts value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCounts() => $_has(4);
  @$pb.TagNumber(5)
  void clearCounts() => $_clearField(5);
  @$pb.TagNumber(5)
  WritebackCounts ensureCounts() => $_ensure(4);

  @$pb.TagNumber(6)
  $pb.PbList<WritebackPreviewEntry> get firstPage => $_getList(5);

  @$pb.TagNumber(7)
  $core.String get nextCursor => $_getSZ(6);
  @$pb.TagNumber(7)
  set nextCursor($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasNextCursor() => $_has(6);
  @$pb.TagNumber(7)
  void clearNextCursor() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get operationId => $_getSZ(7);
  @$pb.TagNumber(8)
  set operationId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOperationId() => $_has(7);
  @$pb.TagNumber(8)
  void clearOperationId() => $_clearField(8);
}

class GetWritebackPreviewRequest extends $pb.GeneratedMessage {
  factory GetWritebackPreviewRequest({
    RequestMeta? meta,
    $core.String? previewId,
    $core.String? cursor,
    $core.int? pageSize,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (previewId != null) result.previewId = previewId;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    return result;
  }

  GetWritebackPreviewRequest._();

  factory GetWritebackPreviewRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWritebackPreviewRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWritebackPreviewRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'previewId')
    ..aOS(3, _omitFieldNames ? '' : 'cursor')
    ..aI(4, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWritebackPreviewRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWritebackPreviewRequest copyWith(
          void Function(GetWritebackPreviewRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetWritebackPreviewRequest))
          as GetWritebackPreviewRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWritebackPreviewRequest create() => GetWritebackPreviewRequest._();
  @$core.override
  GetWritebackPreviewRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetWritebackPreviewRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWritebackPreviewRequest>(create);
  static GetWritebackPreviewRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get previewId => $_getSZ(1);
  @$pb.TagNumber(2)
  set previewId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPreviewId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreviewId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get cursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set cursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearCursor() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get pageSize => $_getIZ(3);
  @$pb.TagNumber(4)
  set pageSize($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPageSize() => $_has(3);
  @$pb.TagNumber(4)
  void clearPageSize() => $_clearField(4);
}

class GetWritebackPreviewResponse extends $pb.GeneratedMessage {
  factory GetWritebackPreviewResponse({
    ResponseMeta? meta,
    $core.Iterable<WritebackPreviewEntry>? entries,
    $core.String? nextCursor,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (entries != null) result.entries.addAll(entries);
    if (nextCursor != null) result.nextCursor = nextCursor;
    return result;
  }

  GetWritebackPreviewResponse._();

  factory GetWritebackPreviewResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetWritebackPreviewResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetWritebackPreviewResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..pPM<WritebackPreviewEntry>(2, _omitFieldNames ? '' : 'entries',
        subBuilder: WritebackPreviewEntry.create)
    ..aOS(3, _omitFieldNames ? '' : 'nextCursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWritebackPreviewResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetWritebackPreviewResponse copyWith(
          void Function(GetWritebackPreviewResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetWritebackPreviewResponse))
          as GetWritebackPreviewResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetWritebackPreviewResponse create() =>
      GetWritebackPreviewResponse._();
  @$core.override
  GetWritebackPreviewResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetWritebackPreviewResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetWritebackPreviewResponse>(create);
  static GetWritebackPreviewResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<WritebackPreviewEntry> get entries => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get nextCursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set nextCursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNextCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearNextCursor() => $_clearField(3);
}

class ApplyWritebackRequest extends $pb.GeneratedMessage {
  factory ApplyWritebackRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? intentId,
    $core.String? grantId,
    $core.String? previewId,
    $fixnum.Int64? previewVersion,
    $core.String? applyTicket,
    $core.String? operationId,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (intentId != null) result.intentId = intentId;
    if (grantId != null) result.grantId = grantId;
    if (previewId != null) result.previewId = previewId;
    if (previewVersion != null) result.previewVersion = previewVersion;
    if (applyTicket != null) result.applyTicket = applyTicket;
    if (operationId != null) result.operationId = operationId;
    return result;
  }

  ApplyWritebackRequest._();

  factory ApplyWritebackRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ApplyWritebackRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApplyWritebackRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'intentId')
    ..aOS(4, _omitFieldNames ? '' : 'grantId')
    ..aOS(5, _omitFieldNames ? '' : 'previewId')
    ..a<$fixnum.Int64>(
        6, _omitFieldNames ? '' : 'previewVersion', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOS(7, _omitFieldNames ? '' : 'applyTicket')
    ..aOS(8, _omitFieldNames ? '' : 'operationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyWritebackRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyWritebackRequest copyWith(
          void Function(ApplyWritebackRequest) updates) =>
      super.copyWith((message) => updates(message as ApplyWritebackRequest))
          as ApplyWritebackRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApplyWritebackRequest create() => ApplyWritebackRequest._();
  @$core.override
  ApplyWritebackRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ApplyWritebackRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApplyWritebackRequest>(create);
  static ApplyWritebackRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get intentId => $_getSZ(2);
  @$pb.TagNumber(3)
  set intentId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasIntentId() => $_has(2);
  @$pb.TagNumber(3)
  void clearIntentId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get grantId => $_getSZ(3);
  @$pb.TagNumber(4)
  set grantId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGrantId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGrantId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get previewId => $_getSZ(4);
  @$pb.TagNumber(5)
  set previewId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasPreviewId() => $_has(4);
  @$pb.TagNumber(5)
  void clearPreviewId() => $_clearField(5);

  @$pb.TagNumber(6)
  $fixnum.Int64 get previewVersion => $_getI64(5);
  @$pb.TagNumber(6)
  set previewVersion($fixnum.Int64 value) => $_setInt64(5, value);
  @$pb.TagNumber(6)
  $core.bool hasPreviewVersion() => $_has(5);
  @$pb.TagNumber(6)
  void clearPreviewVersion() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get applyTicket => $_getSZ(6);
  @$pb.TagNumber(7)
  set applyTicket($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasApplyTicket() => $_has(6);
  @$pb.TagNumber(7)
  void clearApplyTicket() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get operationId => $_getSZ(7);
  @$pb.TagNumber(8)
  set operationId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOperationId() => $_has(7);
  @$pb.TagNumber(8)
  void clearOperationId() => $_clearField(8);
}

class ApplyWritebackResponse extends $pb.GeneratedMessage {
  factory ApplyWritebackResponse({
    ResponseMeta? meta,
    WritebackResult? result,
    $core.String? resultDigest,
    $core.String? safeSummary,
    $core.String? localAuditRef,
  }) {
    final result$ = create();
    if (meta != null) result$.meta = meta;
    if (result != null) result$.result = result;
    if (resultDigest != null) result$.resultDigest = resultDigest;
    if (safeSummary != null) result$.safeSummary = safeSummary;
    if (localAuditRef != null) result$.localAuditRef = localAuditRef;
    return result$;
  }

  ApplyWritebackResponse._();

  factory ApplyWritebackResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ApplyWritebackResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApplyWritebackResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aE<WritebackResult>(2, _omitFieldNames ? '' : 'result',
        enumValues: WritebackResult.values)
    ..aOS(3, _omitFieldNames ? '' : 'resultDigest')
    ..aOS(4, _omitFieldNames ? '' : 'safeSummary')
    ..aOS(5, _omitFieldNames ? '' : 'localAuditRef')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyWritebackResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyWritebackResponse copyWith(
          void Function(ApplyWritebackResponse) updates) =>
      super.copyWith((message) => updates(message as ApplyWritebackResponse))
          as ApplyWritebackResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApplyWritebackResponse create() => ApplyWritebackResponse._();
  @$core.override
  ApplyWritebackResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static ApplyWritebackResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApplyWritebackResponse>(create);
  static ApplyWritebackResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  WritebackResult get result => $_getN(1);
  @$pb.TagNumber(2)
  set result(WritebackResult value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasResult() => $_has(1);
  @$pb.TagNumber(2)
  void clearResult() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get resultDigest => $_getSZ(2);
  @$pb.TagNumber(3)
  set resultDigest($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasResultDigest() => $_has(2);
  @$pb.TagNumber(3)
  void clearResultDigest() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get safeSummary => $_getSZ(3);
  @$pb.TagNumber(4)
  set safeSummary($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSafeSummary() => $_has(3);
  @$pb.TagNumber(4)
  void clearSafeSummary() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get localAuditRef => $_getSZ(4);
  @$pb.TagNumber(5)
  set localAuditRef($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasLocalAuditRef() => $_has(4);
  @$pb.TagNumber(5)
  void clearLocalAuditRef() => $_clearField(5);
}

class CancelLocalOperationRequest extends $pb.GeneratedMessage {
  factory CancelLocalOperationRequest({
    RequestMeta? meta,
    $core.String? operationId,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (operationId != null) result.operationId = operationId;
    return result;
  }

  CancelLocalOperationRequest._();

  factory CancelLocalOperationRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CancelLocalOperationRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelLocalOperationRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'operationId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelLocalOperationRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelLocalOperationRequest copyWith(
          void Function(CancelLocalOperationRequest) updates) =>
      super.copyWith(
              (message) => updates(message as CancelLocalOperationRequest))
          as CancelLocalOperationRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CancelLocalOperationRequest create() =>
      CancelLocalOperationRequest._();
  @$core.override
  CancelLocalOperationRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CancelLocalOperationRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelLocalOperationRequest>(create);
  static CancelLocalOperationRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get operationId => $_getSZ(1);
  @$pb.TagNumber(2)
  set operationId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOperationId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOperationId() => $_clearField(2);
}

class CancelLocalOperationResponse extends $pb.GeneratedMessage {
  factory CancelLocalOperationResponse({
    ResponseMeta? meta,
    LocalOperationState? state,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (state != null) result.state = state;
    return result;
  }

  CancelLocalOperationResponse._();

  factory CancelLocalOperationResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CancelLocalOperationResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CancelLocalOperationResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..aE<LocalOperationState>(2, _omitFieldNames ? '' : 'state',
        enumValues: LocalOperationState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelLocalOperationResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CancelLocalOperationResponse copyWith(
          void Function(CancelLocalOperationResponse) updates) =>
      super.copyWith(
              (message) => updates(message as CancelLocalOperationResponse))
          as CancelLocalOperationResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CancelLocalOperationResponse create() =>
      CancelLocalOperationResponse._();
  @$core.override
  CancelLocalOperationResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CancelLocalOperationResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CancelLocalOperationResponse>(create);
  static CancelLocalOperationResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  LocalOperationState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(LocalOperationState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);
}

class GetLocalAuditSummaryRequest extends $pb.GeneratedMessage {
  factory GetLocalAuditSummaryRequest({
    RequestMeta? meta,
    $core.String? officeId,
    $core.String? workContextId,
    $core.String? grantId,
    $core.String? intentId,
    $core.String? cursor,
    $core.int? pageSize,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (officeId != null) result.officeId = officeId;
    if (workContextId != null) result.workContextId = workContextId;
    if (grantId != null) result.grantId = grantId;
    if (intentId != null) result.intentId = intentId;
    if (cursor != null) result.cursor = cursor;
    if (pageSize != null) result.pageSize = pageSize;
    return result;
  }

  GetLocalAuditSummaryRequest._();

  factory GetLocalAuditSummaryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetLocalAuditSummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetLocalAuditSummaryRequest',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<RequestMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: RequestMeta.create)
    ..aOS(2, _omitFieldNames ? '' : 'officeId')
    ..aOS(3, _omitFieldNames ? '' : 'workContextId')
    ..aOS(4, _omitFieldNames ? '' : 'grantId')
    ..aOS(5, _omitFieldNames ? '' : 'intentId')
    ..aOS(6, _omitFieldNames ? '' : 'cursor')
    ..aI(7, _omitFieldNames ? '' : 'pageSize', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLocalAuditSummaryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLocalAuditSummaryRequest copyWith(
          void Function(GetLocalAuditSummaryRequest) updates) =>
      super.copyWith(
              (message) => updates(message as GetLocalAuditSummaryRequest))
          as GetLocalAuditSummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetLocalAuditSummaryRequest create() =>
      GetLocalAuditSummaryRequest._();
  @$core.override
  GetLocalAuditSummaryRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetLocalAuditSummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetLocalAuditSummaryRequest>(create);
  static GetLocalAuditSummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  RequestMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(RequestMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  RequestMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get officeId => $_getSZ(1);
  @$pb.TagNumber(2)
  set officeId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOfficeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearOfficeId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get workContextId => $_getSZ(2);
  @$pb.TagNumber(3)
  set workContextId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWorkContextId() => $_has(2);
  @$pb.TagNumber(3)
  void clearWorkContextId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get grantId => $_getSZ(3);
  @$pb.TagNumber(4)
  set grantId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasGrantId() => $_has(3);
  @$pb.TagNumber(4)
  void clearGrantId() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get intentId => $_getSZ(4);
  @$pb.TagNumber(5)
  set intentId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasIntentId() => $_has(4);
  @$pb.TagNumber(5)
  void clearIntentId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get cursor => $_getSZ(5);
  @$pb.TagNumber(6)
  set cursor($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasCursor() => $_has(5);
  @$pb.TagNumber(6)
  void clearCursor() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.int get pageSize => $_getIZ(6);
  @$pb.TagNumber(7)
  set pageSize($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasPageSize() => $_has(6);
  @$pb.TagNumber(7)
  void clearPageSize() => $_clearField(7);
}

class LocalAuditRow extends $pb.GeneratedMessage {
  factory LocalAuditRow({
    $core.String? auditId,
    $core.String? traceId,
    $core.String? action,
    $core.String? result,
    $core.String? officeId,
    $core.String? workContextId,
    $core.String? grantId,
    $core.String? intentId,
    $core.String? safeSummary,
    $1.Timestamp? occurredAt,
  }) {
    final result$ = create();
    if (auditId != null) result$.auditId = auditId;
    if (traceId != null) result$.traceId = traceId;
    if (action != null) result$.action = action;
    if (result != null) result$.result = result;
    if (officeId != null) result$.officeId = officeId;
    if (workContextId != null) result$.workContextId = workContextId;
    if (grantId != null) result$.grantId = grantId;
    if (intentId != null) result$.intentId = intentId;
    if (safeSummary != null) result$.safeSummary = safeSummary;
    if (occurredAt != null) result$.occurredAt = occurredAt;
    return result$;
  }

  LocalAuditRow._();

  factory LocalAuditRow.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LocalAuditRow.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LocalAuditRow',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'auditId')
    ..aOS(2, _omitFieldNames ? '' : 'traceId')
    ..aOS(3, _omitFieldNames ? '' : 'action')
    ..aOS(4, _omitFieldNames ? '' : 'result')
    ..aOS(5, _omitFieldNames ? '' : 'officeId')
    ..aOS(6, _omitFieldNames ? '' : 'workContextId')
    ..aOS(7, _omitFieldNames ? '' : 'grantId')
    ..aOS(8, _omitFieldNames ? '' : 'intentId')
    ..aOS(9, _omitFieldNames ? '' : 'safeSummary')
    ..aOM<$1.Timestamp>(10, _omitFieldNames ? '' : 'occurredAt',
        subBuilder: $1.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalAuditRow clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LocalAuditRow copyWith(void Function(LocalAuditRow) updates) =>
      super.copyWith((message) => updates(message as LocalAuditRow))
          as LocalAuditRow;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LocalAuditRow create() => LocalAuditRow._();
  @$core.override
  LocalAuditRow createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static LocalAuditRow getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LocalAuditRow>(create);
  static LocalAuditRow? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get auditId => $_getSZ(0);
  @$pb.TagNumber(1)
  set auditId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAuditId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAuditId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get traceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set traceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTraceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTraceId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get action => $_getSZ(2);
  @$pb.TagNumber(3)
  set action($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAction() => $_has(2);
  @$pb.TagNumber(3)
  void clearAction() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get result => $_getSZ(3);
  @$pb.TagNumber(4)
  set result($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasResult() => $_has(3);
  @$pb.TagNumber(4)
  void clearResult() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get officeId => $_getSZ(4);
  @$pb.TagNumber(5)
  set officeId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOfficeId() => $_has(4);
  @$pb.TagNumber(5)
  void clearOfficeId() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.String get workContextId => $_getSZ(5);
  @$pb.TagNumber(6)
  set workContextId($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasWorkContextId() => $_has(5);
  @$pb.TagNumber(6)
  void clearWorkContextId() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get grantId => $_getSZ(6);
  @$pb.TagNumber(7)
  set grantId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasGrantId() => $_has(6);
  @$pb.TagNumber(7)
  void clearGrantId() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.String get intentId => $_getSZ(7);
  @$pb.TagNumber(8)
  set intentId($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasIntentId() => $_has(7);
  @$pb.TagNumber(8)
  void clearIntentId() => $_clearField(8);

  @$pb.TagNumber(9)
  $core.String get safeSummary => $_getSZ(8);
  @$pb.TagNumber(9)
  set safeSummary($core.String value) => $_setString(8, value);
  @$pb.TagNumber(9)
  $core.bool hasSafeSummary() => $_has(8);
  @$pb.TagNumber(9)
  void clearSafeSummary() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.Timestamp get occurredAt => $_getN(9);
  @$pb.TagNumber(10)
  set occurredAt($1.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasOccurredAt() => $_has(9);
  @$pb.TagNumber(10)
  void clearOccurredAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.Timestamp ensureOccurredAt() => $_ensure(9);
}

class GetLocalAuditSummaryResponse extends $pb.GeneratedMessage {
  factory GetLocalAuditSummaryResponse({
    ResponseMeta? meta,
    $core.Iterable<LocalAuditRow>? rows,
    $core.String? nextCursor,
  }) {
    final result = create();
    if (meta != null) result.meta = meta;
    if (rows != null) result.rows.addAll(rows);
    if (nextCursor != null) result.nextCursor = nextCursor;
    return result;
  }

  GetLocalAuditSummaryResponse._();

  factory GetLocalAuditSummaryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetLocalAuditSummaryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetLocalAuditSummaryResponse',
      package:
          const $pb.PackageName(_omitMessageNames ? '' : 'gaea.localaccess.v1'),
      createEmptyInstance: create)
    ..aOM<ResponseMeta>(1, _omitFieldNames ? '' : 'meta',
        subBuilder: ResponseMeta.create)
    ..pPM<LocalAuditRow>(2, _omitFieldNames ? '' : 'rows',
        subBuilder: LocalAuditRow.create)
    ..aOS(3, _omitFieldNames ? '' : 'nextCursor')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLocalAuditSummaryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetLocalAuditSummaryResponse copyWith(
          void Function(GetLocalAuditSummaryResponse) updates) =>
      super.copyWith(
              (message) => updates(message as GetLocalAuditSummaryResponse))
          as GetLocalAuditSummaryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetLocalAuditSummaryResponse create() =>
      GetLocalAuditSummaryResponse._();
  @$core.override
  GetLocalAuditSummaryResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetLocalAuditSummaryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetLocalAuditSummaryResponse>(create);
  static GetLocalAuditSummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  ResponseMeta get meta => $_getN(0);
  @$pb.TagNumber(1)
  set meta(ResponseMeta value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeta() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeta() => $_clearField(1);
  @$pb.TagNumber(1)
  ResponseMeta ensureMeta() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<LocalAuditRow> get rows => $_getList(1);

  @$pb.TagNumber(3)
  $core.String get nextCursor => $_getSZ(2);
  @$pb.TagNumber(3)
  set nextCursor($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasNextCursor() => $_has(2);
  @$pb.TagNumber(3)
  void clearNextCursor() => $_clearField(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
