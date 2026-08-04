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

import 'package:protobuf/protobuf.dart' as $pb;

class Platform extends $pb.ProtobufEnum {
  static const Platform PLATFORM_UNSPECIFIED =
      Platform._(0, _omitEnumNames ? '' : 'PLATFORM_UNSPECIFIED');
  static const Platform PLATFORM_MACOS =
      Platform._(1, _omitEnumNames ? '' : 'PLATFORM_MACOS');
  static const Platform PLATFORM_WINDOWS =
      Platform._(2, _omitEnumNames ? '' : 'PLATFORM_WINDOWS');

  static const $core.List<Platform> values = <Platform>[
    PLATFORM_UNSPECIFIED,
    PLATFORM_MACOS,
    PLATFORM_WINDOWS,
  ];

  static final $core.List<Platform?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static Platform? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Platform._(super.value, super.name);
}

class HostHealth extends $pb.ProtobufEnum {
  static const HostHealth HOST_HEALTH_UNSPECIFIED =
      HostHealth._(0, _omitEnumNames ? '' : 'HOST_HEALTH_UNSPECIFIED');
  static const HostHealth HOST_HEALTH_HEALTHY =
      HostHealth._(1, _omitEnumNames ? '' : 'HOST_HEALTH_HEALTHY');
  static const HostHealth HOST_HEALTH_DEGRADED =
      HostHealth._(2, _omitEnumNames ? '' : 'HOST_HEALTH_DEGRADED');
  static const HostHealth HOST_HEALTH_OFFLINE =
      HostHealth._(3, _omitEnumNames ? '' : 'HOST_HEALTH_OFFLINE');

  static const $core.List<HostHealth> values = <HostHealth>[
    HOST_HEALTH_UNSPECIFIED,
    HOST_HEALTH_HEALTHY,
    HOST_HEALTH_DEGRADED,
    HOST_HEALTH_OFFLINE,
  ];

  static final $core.List<HostHealth?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HostHealth? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HostHealth._(super.value, super.name);
}

class SignatureState extends $pb.ProtobufEnum {
  static const SignatureState SIGNATURE_STATE_UNSPECIFIED =
      SignatureState._(0, _omitEnumNames ? '' : 'SIGNATURE_STATE_UNSPECIFIED');
  static const SignatureState SIGNATURE_STATE_VERIFIED =
      SignatureState._(1, _omitEnumNames ? '' : 'SIGNATURE_STATE_VERIFIED');
  static const SignatureState SIGNATURE_STATE_UNVERIFIED =
      SignatureState._(2, _omitEnumNames ? '' : 'SIGNATURE_STATE_UNVERIFIED');
  static const SignatureState SIGNATURE_STATE_REJECTED =
      SignatureState._(3, _omitEnumNames ? '' : 'SIGNATURE_STATE_REJECTED');

  static const $core.List<SignatureState> values = <SignatureState>[
    SIGNATURE_STATE_UNSPECIFIED,
    SIGNATURE_STATE_VERIFIED,
    SIGNATURE_STATE_UNVERIFIED,
    SIGNATURE_STATE_REJECTED,
  ];

  static final $core.List<SignatureState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SignatureState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SignatureState._(super.value, super.name);
}

class FolderOperation extends $pb.ProtobufEnum {
  static const FolderOperation FOLDER_OPERATION_UNSPECIFIED = FolderOperation._(
      0, _omitEnumNames ? '' : 'FOLDER_OPERATION_UNSPECIFIED');
  static const FolderOperation FOLDER_OPERATION_READ =
      FolderOperation._(1, _omitEnumNames ? '' : 'FOLDER_OPERATION_READ');
  static const FolderOperation FOLDER_OPERATION_MODIFY =
      FolderOperation._(2, _omitEnumNames ? '' : 'FOLDER_OPERATION_MODIFY');
  static const FolderOperation FOLDER_OPERATION_CREATE =
      FolderOperation._(3, _omitEnumNames ? '' : 'FOLDER_OPERATION_CREATE');
  static const FolderOperation FOLDER_OPERATION_MOVE =
      FolderOperation._(4, _omitEnumNames ? '' : 'FOLDER_OPERATION_MOVE');
  static const FolderOperation FOLDER_OPERATION_DELETE =
      FolderOperation._(5, _omitEnumNames ? '' : 'FOLDER_OPERATION_DELETE');

  static const $core.List<FolderOperation> values = <FolderOperation>[
    FOLDER_OPERATION_UNSPECIFIED,
    FOLDER_OPERATION_READ,
    FOLDER_OPERATION_MODIFY,
    FOLDER_OPERATION_CREATE,
    FOLDER_OPERATION_MOVE,
    FOLDER_OPERATION_DELETE,
  ];

  static final $core.List<FolderOperation?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static FolderOperation? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FolderOperation._(super.value, super.name);
}

class FolderGrantState extends $pb.ProtobufEnum {
  static const FolderGrantState FOLDER_GRANT_STATE_UNSPECIFIED =
      FolderGrantState._(
          0, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_UNSPECIFIED');
  static const FolderGrantState FOLDER_GRANT_STATE_PENDING =
      FolderGrantState._(1, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_PENDING');
  static const FolderGrantState FOLDER_GRANT_STATE_ACTIVE =
      FolderGrantState._(2, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_ACTIVE');
  static const FolderGrantState FOLDER_GRANT_STATE_REVOKED =
      FolderGrantState._(3, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_REVOKED');
  static const FolderGrantState FOLDER_GRANT_STATE_EXPIRED =
      FolderGrantState._(4, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_EXPIRED');
  static const FolderGrantState FOLDER_GRANT_STATE_INVALID =
      FolderGrantState._(5, _omitEnumNames ? '' : 'FOLDER_GRANT_STATE_INVALID');

  static const $core.List<FolderGrantState> values = <FolderGrantState>[
    FOLDER_GRANT_STATE_UNSPECIFIED,
    FOLDER_GRANT_STATE_PENDING,
    FOLDER_GRANT_STATE_ACTIVE,
    FOLDER_GRANT_STATE_REVOKED,
    FOLDER_GRANT_STATE_EXPIRED,
    FOLDER_GRANT_STATE_INVALID,
  ];

  static final $core.List<FolderGrantState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static FolderGrantState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FolderGrantState._(super.value, super.name);
}

class WritebackOperation extends $pb.ProtobufEnum {
  static const WritebackOperation WRITEBACK_OPERATION_UNSPECIFIED =
      WritebackOperation._(
          0, _omitEnumNames ? '' : 'WRITEBACK_OPERATION_UNSPECIFIED');
  static const WritebackOperation WRITEBACK_OPERATION_CREATE =
      WritebackOperation._(
          1, _omitEnumNames ? '' : 'WRITEBACK_OPERATION_CREATE');
  static const WritebackOperation WRITEBACK_OPERATION_MODIFY =
      WritebackOperation._(
          2, _omitEnumNames ? '' : 'WRITEBACK_OPERATION_MODIFY');
  static const WritebackOperation WRITEBACK_OPERATION_MOVE =
      WritebackOperation._(3, _omitEnumNames ? '' : 'WRITEBACK_OPERATION_MOVE');
  static const WritebackOperation WRITEBACK_OPERATION_DELETE =
      WritebackOperation._(
          4, _omitEnumNames ? '' : 'WRITEBACK_OPERATION_DELETE');

  static const $core.List<WritebackOperation> values = <WritebackOperation>[
    WRITEBACK_OPERATION_UNSPECIFIED,
    WRITEBACK_OPERATION_CREATE,
    WRITEBACK_OPERATION_MODIFY,
    WRITEBACK_OPERATION_MOVE,
    WRITEBACK_OPERATION_DELETE,
  ];

  static final $core.List<WritebackOperation?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static WritebackOperation? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WritebackOperation._(super.value, super.name);
}

class WritebackResult extends $pb.ProtobufEnum {
  static const WritebackResult WRITEBACK_RESULT_UNSPECIFIED = WritebackResult._(
      0, _omitEnumNames ? '' : 'WRITEBACK_RESULT_UNSPECIFIED');
  static const WritebackResult WRITEBACK_RESULT_SUCCEEDED =
      WritebackResult._(1, _omitEnumNames ? '' : 'WRITEBACK_RESULT_SUCCEEDED');
  static const WritebackResult WRITEBACK_RESULT_CONFLICT =
      WritebackResult._(2, _omitEnumNames ? '' : 'WRITEBACK_RESULT_CONFLICT');
  static const WritebackResult WRITEBACK_RESULT_FAILED =
      WritebackResult._(3, _omitEnumNames ? '' : 'WRITEBACK_RESULT_FAILED');
  static const WritebackResult WRITEBACK_RESULT_UNKNOWN =
      WritebackResult._(4, _omitEnumNames ? '' : 'WRITEBACK_RESULT_UNKNOWN');

  static const $core.List<WritebackResult> values = <WritebackResult>[
    WRITEBACK_RESULT_UNSPECIFIED,
    WRITEBACK_RESULT_SUCCEEDED,
    WRITEBACK_RESULT_CONFLICT,
    WRITEBACK_RESULT_FAILED,
    WRITEBACK_RESULT_UNKNOWN,
  ];

  static final $core.List<WritebackResult?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static WritebackResult? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const WritebackResult._(super.value, super.name);
}

class LocalOperationState extends $pb.ProtobufEnum {
  static const LocalOperationState LOCAL_OPERATION_STATE_UNSPECIFIED =
      LocalOperationState._(
          0, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_UNSPECIFIED');
  static const LocalOperationState LOCAL_OPERATION_STATE_PENDING =
      LocalOperationState._(
          1, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_PENDING');
  static const LocalOperationState LOCAL_OPERATION_STATE_RUNNING =
      LocalOperationState._(
          2, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_RUNNING');
  static const LocalOperationState LOCAL_OPERATION_STATE_SUCCEEDED =
      LocalOperationState._(
          3, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_SUCCEEDED');
  static const LocalOperationState LOCAL_OPERATION_STATE_CONFLICT =
      LocalOperationState._(
          4, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_CONFLICT');
  static const LocalOperationState LOCAL_OPERATION_STATE_FAILED =
      LocalOperationState._(
          5, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_FAILED');
  static const LocalOperationState LOCAL_OPERATION_STATE_CANCELLED =
      LocalOperationState._(
          6, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_CANCELLED');
  static const LocalOperationState LOCAL_OPERATION_STATE_UNKNOWN =
      LocalOperationState._(
          7, _omitEnumNames ? '' : 'LOCAL_OPERATION_STATE_UNKNOWN');

  static const $core.List<LocalOperationState> values = <LocalOperationState>[
    LOCAL_OPERATION_STATE_UNSPECIFIED,
    LOCAL_OPERATION_STATE_PENDING,
    LOCAL_OPERATION_STATE_RUNNING,
    LOCAL_OPERATION_STATE_SUCCEEDED,
    LOCAL_OPERATION_STATE_CONFLICT,
    LOCAL_OPERATION_STATE_FAILED,
    LOCAL_OPERATION_STATE_CANCELLED,
    LOCAL_OPERATION_STATE_UNKNOWN,
  ];

  static final $core.List<LocalOperationState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static LocalOperationState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const LocalOperationState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
