// This is a generated file - do not edit.
//
// Generated from v1/local_access.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use platformDescriptor instead')
const Platform$json = {
  '1': 'Platform',
  '2': [
    {'1': 'PLATFORM_UNSPECIFIED', '2': 0},
    {'1': 'PLATFORM_MACOS', '2': 1},
    {'1': 'PLATFORM_WINDOWS', '2': 2},
  ],
};

/// Descriptor for `Platform`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List platformDescriptor = $convert.base64Decode(
    'CghQbGF0Zm9ybRIYChRQTEFURk9STV9VTlNQRUNJRklFRBAAEhIKDlBMQVRGT1JNX01BQ09TEA'
    'ESFAoQUExBVEZPUk1fV0lORE9XUxAC');

@$core.Deprecated('Use hostHealthDescriptor instead')
const HostHealth$json = {
  '1': 'HostHealth',
  '2': [
    {'1': 'HOST_HEALTH_UNSPECIFIED', '2': 0},
    {'1': 'HOST_HEALTH_HEALTHY', '2': 1},
    {'1': 'HOST_HEALTH_DEGRADED', '2': 2},
    {'1': 'HOST_HEALTH_OFFLINE', '2': 3},
  ],
};

/// Descriptor for `HostHealth`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List hostHealthDescriptor = $convert.base64Decode(
    'CgpIb3N0SGVhbHRoEhsKF0hPU1RfSEVBTFRIX1VOU1BFQ0lGSUVEEAASFwoTSE9TVF9IRUFMVE'
    'hfSEVBTFRIWRABEhgKFEhPU1RfSEVBTFRIX0RFR1JBREVEEAISFwoTSE9TVF9IRUFMVEhfT0ZG'
    'TElORRAD');

@$core.Deprecated('Use signatureStateDescriptor instead')
const SignatureState$json = {
  '1': 'SignatureState',
  '2': [
    {'1': 'SIGNATURE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'SIGNATURE_STATE_VERIFIED', '2': 1},
    {'1': 'SIGNATURE_STATE_UNVERIFIED', '2': 2},
    {'1': 'SIGNATURE_STATE_REJECTED', '2': 3},
  ],
};

/// Descriptor for `SignatureState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List signatureStateDescriptor = $convert.base64Decode(
    'Cg5TaWduYXR1cmVTdGF0ZRIfChtTSUdOQVRVUkVfU1RBVEVfVU5TUEVDSUZJRUQQABIcChhTSU'
    'dOQVRVUkVfU1RBVEVfVkVSSUZJRUQQARIeChpTSUdOQVRVUkVfU1RBVEVfVU5WRVJJRklFRBAC'
    'EhwKGFNJR05BVFVSRV9TVEFURV9SRUpFQ1RFRBAD');

@$core.Deprecated('Use folderOperationDescriptor instead')
const FolderOperation$json = {
  '1': 'FolderOperation',
  '2': [
    {'1': 'FOLDER_OPERATION_UNSPECIFIED', '2': 0},
    {'1': 'FOLDER_OPERATION_READ', '2': 1},
    {'1': 'FOLDER_OPERATION_MODIFY', '2': 2},
    {'1': 'FOLDER_OPERATION_CREATE', '2': 3},
    {'1': 'FOLDER_OPERATION_MOVE', '2': 4},
    {'1': 'FOLDER_OPERATION_DELETE', '2': 5},
  ],
};

/// Descriptor for `FolderOperation`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List folderOperationDescriptor = $convert.base64Decode(
    'Cg9Gb2xkZXJPcGVyYXRpb24SIAocRk9MREVSX09QRVJBVElPTl9VTlNQRUNJRklFRBAAEhkKFU'
    'ZPTERFUl9PUEVSQVRJT05fUkVBRBABEhsKF0ZPTERFUl9PUEVSQVRJT05fTU9ESUZZEAISGwoX'
    'Rk9MREVSX09QRVJBVElPTl9DUkVBVEUQAxIZChVGT0xERVJfT1BFUkFUSU9OX01PVkUQBBIbCh'
    'dGT0xERVJfT1BFUkFUSU9OX0RFTEVURRAF');

@$core.Deprecated('Use folderGrantStateDescriptor instead')
const FolderGrantState$json = {
  '1': 'FolderGrantState',
  '2': [
    {'1': 'FOLDER_GRANT_STATE_UNSPECIFIED', '2': 0},
    {'1': 'FOLDER_GRANT_STATE_PENDING', '2': 1},
    {'1': 'FOLDER_GRANT_STATE_ACTIVE', '2': 2},
    {'1': 'FOLDER_GRANT_STATE_REVOKED', '2': 3},
    {'1': 'FOLDER_GRANT_STATE_EXPIRED', '2': 4},
    {'1': 'FOLDER_GRANT_STATE_INVALID', '2': 5},
  ],
};

/// Descriptor for `FolderGrantState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List folderGrantStateDescriptor = $convert.base64Decode(
    'ChBGb2xkZXJHcmFudFN0YXRlEiIKHkZPTERFUl9HUkFOVF9TVEFURV9VTlNQRUNJRklFRBAAEh'
    '4KGkZPTERFUl9HUkFOVF9TVEFURV9QRU5ESU5HEAESHQoZRk9MREVSX0dSQU5UX1NUQVRFX0FD'
    'VElWRRACEh4KGkZPTERFUl9HUkFOVF9TVEFURV9SRVZPS0VEEAMSHgoaRk9MREVSX0dSQU5UX1'
    'NUQVRFX0VYUElSRUQQBBIeChpGT0xERVJfR1JBTlRfU1RBVEVfSU5WQUxJRBAF');

@$core.Deprecated('Use writebackOperationDescriptor instead')
const WritebackOperation$json = {
  '1': 'WritebackOperation',
  '2': [
    {'1': 'WRITEBACK_OPERATION_UNSPECIFIED', '2': 0},
    {'1': 'WRITEBACK_OPERATION_CREATE', '2': 1},
    {'1': 'WRITEBACK_OPERATION_MODIFY', '2': 2},
    {'1': 'WRITEBACK_OPERATION_MOVE', '2': 3},
    {'1': 'WRITEBACK_OPERATION_DELETE', '2': 4},
  ],
};

/// Descriptor for `WritebackOperation`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List writebackOperationDescriptor = $convert.base64Decode(
    'ChJXcml0ZWJhY2tPcGVyYXRpb24SIwofV1JJVEVCQUNLX09QRVJBVElPTl9VTlNQRUNJRklFRB'
    'AAEh4KGldSSVRFQkFDS19PUEVSQVRJT05fQ1JFQVRFEAESHgoaV1JJVEVCQUNLX09QRVJBVElP'
    'Tl9NT0RJRlkQAhIcChhXUklURUJBQ0tfT1BFUkFUSU9OX01PVkUQAxIeChpXUklURUJBQ0tfT1'
    'BFUkFUSU9OX0RFTEVURRAE');

@$core.Deprecated('Use writebackResultDescriptor instead')
const WritebackResult$json = {
  '1': 'WritebackResult',
  '2': [
    {'1': 'WRITEBACK_RESULT_UNSPECIFIED', '2': 0},
    {'1': 'WRITEBACK_RESULT_SUCCEEDED', '2': 1},
    {'1': 'WRITEBACK_RESULT_CONFLICT', '2': 2},
    {'1': 'WRITEBACK_RESULT_FAILED', '2': 3},
    {'1': 'WRITEBACK_RESULT_UNKNOWN', '2': 4},
  ],
};

/// Descriptor for `WritebackResult`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List writebackResultDescriptor = $convert.base64Decode(
    'Cg9Xcml0ZWJhY2tSZXN1bHQSIAocV1JJVEVCQUNLX1JFU1VMVF9VTlNQRUNJRklFRBAAEh4KGl'
    'dSSVRFQkFDS19SRVNVTFRfU1VDQ0VFREVEEAESHQoZV1JJVEVCQUNLX1JFU1VMVF9DT05GTElD'
    'VBACEhsKF1dSSVRFQkFDS19SRVNVTFRfRkFJTEVEEAMSHAoYV1JJVEVCQUNLX1JFU1VMVF9VTk'
    'tOT1dOEAQ=');

@$core.Deprecated('Use localOperationStateDescriptor instead')
const LocalOperationState$json = {
  '1': 'LocalOperationState',
  '2': [
    {'1': 'LOCAL_OPERATION_STATE_UNSPECIFIED', '2': 0},
    {'1': 'LOCAL_OPERATION_STATE_PENDING', '2': 1},
    {'1': 'LOCAL_OPERATION_STATE_RUNNING', '2': 2},
    {'1': 'LOCAL_OPERATION_STATE_SUCCEEDED', '2': 3},
    {'1': 'LOCAL_OPERATION_STATE_CONFLICT', '2': 4},
    {'1': 'LOCAL_OPERATION_STATE_FAILED', '2': 5},
    {'1': 'LOCAL_OPERATION_STATE_CANCELLED', '2': 6},
    {'1': 'LOCAL_OPERATION_STATE_UNKNOWN', '2': 7},
  ],
};

/// Descriptor for `LocalOperationState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List localOperationStateDescriptor = $convert.base64Decode(
    'ChNMb2NhbE9wZXJhdGlvblN0YXRlEiUKIUxPQ0FMX09QRVJBVElPTl9TVEFURV9VTlNQRUNJRk'
    'lFRBAAEiEKHUxPQ0FMX09QRVJBVElPTl9TVEFURV9QRU5ESU5HEAESIQodTE9DQUxfT1BFUkFU'
    'SU9OX1NUQVRFX1JVTk5JTkcQAhIjCh9MT0NBTF9PUEVSQVRJT05fU1RBVEVfU1VDQ0VFREVEEA'
    'MSIgoeTE9DQUxfT1BFUkFUSU9OX1NUQVRFX0NPTkZMSUNUEAQSIAocTE9DQUxfT1BFUkFUSU9O'
    'X1NUQVRFX0ZBSUxFRBAFEiMKH0xPQ0FMX09QRVJBVElPTl9TVEFURV9DQU5DRUxMRUQQBhIhCh'
    '1MT0NBTF9PUEVSQVRJT05fU1RBVEVfVU5LTk9XThAH');

@$core.Deprecated('Use requestMetaDescriptor instead')
const RequestMeta$json = {
  '1': 'RequestMeta',
  '2': [
    {'1': 'protocol_major', '3': 1, '4': 1, '5': 13, '10': 'protocolMajor'},
    {'1': 'protocol_minor', '3': 2, '4': 1, '5': 13, '10': 'protocolMinor'},
    {
      '1': 'ipc_session_ticket',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'ipcSessionTicket'
    },
    {'1': 'trace_id', '3': 4, '4': 1, '5': 9, '10': 'traceId'},
    {'1': 'request_id', '3': 5, '4': 1, '5': 9, '10': 'requestId'},
  ],
};

/// Descriptor for `RequestMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestMetaDescriptor = $convert.base64Decode(
    'CgtSZXF1ZXN0TWV0YRIlCg5wcm90b2NvbF9tYWpvchgBIAEoDVINcHJvdG9jb2xNYWpvchIlCg'
    '5wcm90b2NvbF9taW5vchgCIAEoDVINcHJvdG9jb2xNaW5vchIsChJpcGNfc2Vzc2lvbl90aWNr'
    'ZXQYAyABKAlSEGlwY1Nlc3Npb25UaWNrZXQSGQoIdHJhY2VfaWQYBCABKAlSB3RyYWNlSWQSHQ'
    'oKcmVxdWVzdF9pZBgFIAEoCVIJcmVxdWVzdElk');

@$core.Deprecated('Use responseMetaDescriptor instead')
const ResponseMeta$json = {
  '1': 'ResponseMeta',
  '2': [
    {'1': 'protocol_major', '3': 1, '4': 1, '5': 13, '10': 'protocolMajor'},
    {'1': 'protocol_minor', '3': 2, '4': 1, '5': 13, '10': 'protocolMinor'},
    {'1': 'trace_id', '3': 3, '4': 1, '5': 9, '10': 'traceId'},
    {'1': 'request_id', '3': 4, '4': 1, '5': 9, '10': 'requestId'},
  ],
};

/// Descriptor for `ResponseMeta`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List responseMetaDescriptor = $convert.base64Decode(
    'CgxSZXNwb25zZU1ldGESJQoOcHJvdG9jb2xfbWFqb3IYASABKA1SDXByb3RvY29sTWFqb3ISJQ'
    'oOcHJvdG9jb2xfbWlub3IYAiABKA1SDXByb3RvY29sTWlub3ISGQoIdHJhY2VfaWQYAyABKAlS'
    'B3RyYWNlSWQSHQoKcmVxdWVzdF9pZBgEIAEoCVIJcmVxdWVzdElk');

@$core.Deprecated('Use getHostStatusRequestDescriptor instead')
const GetHostStatusRequest$json = {
  '1': 'GetHostStatusRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
  ],
};

/// Descriptor for `GetHostStatusRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHostStatusRequestDescriptor = $convert.base64Decode(
    'ChRHZXRIb3N0U3RhdHVzUmVxdWVzdBI0CgRtZXRhGAEgASgLMiAuZ2FlYS5sb2NhbGFjY2Vzcy'
    '52MS5SZXF1ZXN0TWV0YVIEbWV0YQ==');

@$core.Deprecated('Use getHostStatusResponseDescriptor instead')
const GetHostStatusResponse$json = {
  '1': 'GetHostStatusResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {'1': 'host_id', '3': 2, '4': 1, '5': 9, '10': 'hostId'},
    {
      '1': 'platform',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.Platform',
      '10': 'platform'
    },
    {'1': 'service_version', '3': 4, '4': 1, '5': 9, '10': 'serviceVersion'},
    {'1': 'protocol_major', '3': 5, '4': 1, '5': 13, '10': 'protocolMajor'},
    {'1': 'protocol_minor', '3': 6, '4': 1, '5': 13, '10': 'protocolMinor'},
    {'1': 'capabilities', '3': 7, '4': 3, '5': 9, '10': 'capabilities'},
    {
      '1': 'signature_state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.SignatureState',
      '10': 'signatureState'
    },
    {
      '1': 'health',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.HostHealth',
      '10': 'health'
    },
    {
      '1': 'last_audit_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'lastAuditAt'
    },
  ],
};

/// Descriptor for `GetHostStatusResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHostStatusResponseDescriptor = $convert.base64Decode(
    'ChVHZXRIb3N0U3RhdHVzUmVzcG9uc2USNQoEbWV0YRgBIAEoCzIhLmdhZWEubG9jYWxhY2Nlc3'
    'MudjEuUmVzcG9uc2VNZXRhUgRtZXRhEhcKB2hvc3RfaWQYAiABKAlSBmhvc3RJZBI5CghwbGF0'
    'Zm9ybRgDIAEoDjIdLmdhZWEubG9jYWxhY2Nlc3MudjEuUGxhdGZvcm1SCHBsYXRmb3JtEicKD3'
    'NlcnZpY2VfdmVyc2lvbhgEIAEoCVIOc2VydmljZVZlcnNpb24SJQoOcHJvdG9jb2xfbWFqb3IY'
    'BSABKA1SDXByb3RvY29sTWFqb3ISJQoOcHJvdG9jb2xfbWlub3IYBiABKA1SDXByb3RvY29sTW'
    'lub3ISIgoMY2FwYWJpbGl0aWVzGAcgAygJUgxjYXBhYmlsaXRpZXMSTAoPc2lnbmF0dXJlX3N0'
    'YXRlGAggASgOMiMuZ2FlYS5sb2NhbGFjY2Vzcy52MS5TaWduYXR1cmVTdGF0ZVIOc2lnbmF0dX'
    'JlU3RhdGUSNwoGaGVhbHRoGAkgASgOMh8uZ2FlYS5sb2NhbGFjY2Vzcy52MS5Ib3N0SGVhbHRo'
    'UgZoZWFsdGgSPgoNbGFzdF9hdWRpdF9hdBgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3'
    'RhbXBSC2xhc3RBdWRpdEF0');

@$core.Deprecated('Use selectFolderRequestDescriptor instead')
const SelectFolderRequest$json = {
  '1': 'SelectFolderRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'work_context_id', '3': 3, '4': 1, '5': 9, '10': 'workContextId'},
    {'1': 'operation_ticket', '3': 4, '4': 1, '5': 9, '10': 'operationTicket'},
    {
      '1': 'foreground_user_action',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'foregroundUserAction'
    },
  ],
};

/// Descriptor for `SelectFolderRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List selectFolderRequestDescriptor = $convert.base64Decode(
    'ChNTZWxlY3RGb2xkZXJSZXF1ZXN0EjQKBG1ldGEYASABKAsyIC5nYWVhLmxvY2FsYWNjZXNzLn'
    'YxLlJlcXVlc3RNZXRhUgRtZXRhEhsKCW9mZmljZV9pZBgCIAEoCVIIb2ZmaWNlSWQSJgoPd29y'
    'a19jb250ZXh0X2lkGAMgASgJUg13b3JrQ29udGV4dElkEikKEG9wZXJhdGlvbl90aWNrZXQYBC'
    'ABKAlSD29wZXJhdGlvblRpY2tldBI0ChZmb3JlZ3JvdW5kX3VzZXJfYWN0aW9uGAUgASgIUhRm'
    'b3JlZ3JvdW5kVXNlckFjdGlvbg==');

@$core.Deprecated('Use selectFolderResponseDescriptor instead')
const SelectFolderResponse$json = {
  '1': 'SelectFolderResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {'1': 'cancelled', '3': 2, '4': 1, '5': 8, '10': 'cancelled'},
    {'1': 'selection_token', '3': 3, '4': 1, '5': 9, '10': 'selectionToken'},
    {'1': 'display_name', '3': 4, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'logical_root_hint', '3': 5, '4': 1, '5': 9, '10': 'logicalRootHint'},
    {'1': 'volume_kind', '3': 6, '4': 1, '5': 9, '10': 'volumeKind'},
    {
      '1': 'expires_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
  ],
};

/// Descriptor for `SelectFolderResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List selectFolderResponseDescriptor = $convert.base64Decode(
    'ChRTZWxlY3RGb2xkZXJSZXNwb25zZRI1CgRtZXRhGAEgASgLMiEuZ2FlYS5sb2NhbGFjY2Vzcy'
    '52MS5SZXNwb25zZU1ldGFSBG1ldGESHAoJY2FuY2VsbGVkGAIgASgIUgljYW5jZWxsZWQSJwoP'
    'c2VsZWN0aW9uX3Rva2VuGAMgASgJUg5zZWxlY3Rpb25Ub2tlbhIhCgxkaXNwbGF5X25hbWUYBC'
    'ABKAlSC2Rpc3BsYXlOYW1lEioKEWxvZ2ljYWxfcm9vdF9oaW50GAUgASgJUg9sb2dpY2FsUm9v'
    'dEhpbnQSHwoLdm9sdW1lX2tpbmQYBiABKAlSCnZvbHVtZUtpbmQSOQoKZXhwaXJlc19hdBgHIA'
    'EoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWV4cGlyZXNBdA==');

@$core.Deprecated('Use createFolderGrantRequestDescriptor instead')
const CreateFolderGrantRequest$json = {
  '1': 'CreateFolderGrantRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'selection_token', '3': 2, '4': 1, '5': 9, '10': 'selectionToken'},
    {'1': 'office_id', '3': 3, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'work_context_id', '3': 4, '4': 1, '5': 9, '10': 'workContextId'},
    {'1': 'user_id', '3': 5, '4': 1, '5': 9, '10': 'userId'},
    {
      '1': 'operations',
      '3': 6,
      '4': 3,
      '5': 14,
      '6': '.gaea.localaccess.v1.FolderOperation',
      '10': 'operations'
    },
    {
      '1': 'expires_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
    {'1': 'operation_ticket', '3': 8, '4': 1, '5': 9, '10': 'operationTicket'},
  ],
};

/// Descriptor for `CreateFolderGrantRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createFolderGrantRequestDescriptor = $convert.base64Decode(
    'ChhDcmVhdGVGb2xkZXJHcmFudFJlcXVlc3QSNAoEbWV0YRgBIAEoCzIgLmdhZWEubG9jYWxhY2'
    'Nlc3MudjEuUmVxdWVzdE1ldGFSBG1ldGESJwoPc2VsZWN0aW9uX3Rva2VuGAIgASgJUg5zZWxl'
    'Y3Rpb25Ub2tlbhIbCglvZmZpY2VfaWQYAyABKAlSCG9mZmljZUlkEiYKD3dvcmtfY29udGV4dF'
    '9pZBgEIAEoCVINd29ya0NvbnRleHRJZBIXCgd1c2VyX2lkGAUgASgJUgZ1c2VySWQSRAoKb3Bl'
    'cmF0aW9ucxgGIAMoDjIkLmdhZWEubG9jYWxhY2Nlc3MudjEuRm9sZGVyT3BlcmF0aW9uUgpvcG'
    'VyYXRpb25zEjkKCmV4cGlyZXNfYXQYByABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1w'
    'UglleHBpcmVzQXQSKQoQb3BlcmF0aW9uX3RpY2tldBgIIAEoCVIPb3BlcmF0aW9uVGlja2V0');

@$core.Deprecated('Use folderGrantSummaryDescriptor instead')
const FolderGrantSummary$json = {
  '1': 'FolderGrantSummary',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'work_context_id', '3': 3, '4': 1, '5': 9, '10': 'workContextId'},
    {'1': 'host_id', '3': 4, '4': 1, '5': 9, '10': 'hostId'},
    {'1': 'logical_root', '3': 5, '4': 1, '5': 9, '10': 'logicalRoot'},
    {
      '1': 'operations',
      '3': 6,
      '4': 3,
      '5': 14,
      '6': '.gaea.localaccess.v1.FolderOperation',
      '10': 'operations'
    },
    {
      '1': 'expires_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
    {
      '1': 'state',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.FolderGrantState',
      '10': 'state'
    },
    {'1': 'local_digest', '3': 9, '4': 1, '5': 9, '10': 'localDigest'},
    {'1': 'version', '3': 10, '4': 1, '5': 4, '10': 'version'},
  ],
};

/// Descriptor for `FolderGrantSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List folderGrantSummaryDescriptor = $convert.base64Decode(
    'ChJGb2xkZXJHcmFudFN1bW1hcnkSGQoIZ3JhbnRfaWQYASABKAlSB2dyYW50SWQSGwoJb2ZmaW'
    'NlX2lkGAIgASgJUghvZmZpY2VJZBImCg93b3JrX2NvbnRleHRfaWQYAyABKAlSDXdvcmtDb250'
    'ZXh0SWQSFwoHaG9zdF9pZBgEIAEoCVIGaG9zdElkEiEKDGxvZ2ljYWxfcm9vdBgFIAEoCVILbG'
    '9naWNhbFJvb3QSRAoKb3BlcmF0aW9ucxgGIAMoDjIkLmdhZWEubG9jYWxhY2Nlc3MudjEuRm9s'
    'ZGVyT3BlcmF0aW9uUgpvcGVyYXRpb25zEjkKCmV4cGlyZXNfYXQYByABKAsyGi5nb29nbGUucH'
    'JvdG9idWYuVGltZXN0YW1wUglleHBpcmVzQXQSOwoFc3RhdGUYCCABKA4yJS5nYWVhLmxvY2Fs'
    'YWNjZXNzLnYxLkZvbGRlckdyYW50U3RhdGVSBXN0YXRlEiEKDGxvY2FsX2RpZ2VzdBgJIAEoCV'
    'ILbG9jYWxEaWdlc3QSGAoHdmVyc2lvbhgKIAEoBFIHdmVyc2lvbg==');

@$core.Deprecated('Use createFolderGrantResponseDescriptor instead')
const CreateFolderGrantResponse$json = {
  '1': 'CreateFolderGrantResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'grant',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.FolderGrantSummary',
      '10': 'grant'
    },
  ],
};

/// Descriptor for `CreateFolderGrantResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createFolderGrantResponseDescriptor = $convert.base64Decode(
    'ChlDcmVhdGVGb2xkZXJHcmFudFJlc3BvbnNlEjUKBG1ldGEYASABKAsyIS5nYWVhLmxvY2FsYW'
    'NjZXNzLnYxLlJlc3BvbnNlTWV0YVIEbWV0YRI9CgVncmFudBgCIAEoCzInLmdhZWEubG9jYWxh'
    'Y2Nlc3MudjEuRm9sZGVyR3JhbnRTdW1tYXJ5UgVncmFudA==');

@$core.Deprecated('Use listFolderGrantsRequestDescriptor instead')
const ListFolderGrantsRequest$json = {
  '1': 'ListFolderGrantsRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {
      '1': 'work_context_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'workContextId',
      '17': true
    },
    {
      '1': 'states',
      '3': 4,
      '4': 3,
      '5': 14,
      '6': '.gaea.localaccess.v1.FolderGrantState',
      '10': 'states'
    },
  ],
  '8': [
    {'1': '_work_context_id'},
  ],
};

/// Descriptor for `ListFolderGrantsRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listFolderGrantsRequestDescriptor = $convert.base64Decode(
    'ChdMaXN0Rm9sZGVyR3JhbnRzUmVxdWVzdBI0CgRtZXRhGAEgASgLMiAuZ2FlYS5sb2NhbGFjY2'
    'Vzcy52MS5SZXF1ZXN0TWV0YVIEbWV0YRIbCglvZmZpY2VfaWQYAiABKAlSCG9mZmljZUlkEisK'
    'D3dvcmtfY29udGV4dF9pZBgDIAEoCUgAUg13b3JrQ29udGV4dElkiAEBEj0KBnN0YXRlcxgEIA'
    'MoDjIlLmdhZWEubG9jYWxhY2Nlc3MudjEuRm9sZGVyR3JhbnRTdGF0ZVIGc3RhdGVzQhIKEF93'
    'b3JrX2NvbnRleHRfaWQ=');

@$core.Deprecated('Use listFolderGrantsResponseDescriptor instead')
const ListFolderGrantsResponse$json = {
  '1': 'ListFolderGrantsResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'grants',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.gaea.localaccess.v1.FolderGrantSummary',
      '10': 'grants'
    },
  ],
};

/// Descriptor for `ListFolderGrantsResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listFolderGrantsResponseDescriptor = $convert.base64Decode(
    'ChhMaXN0Rm9sZGVyR3JhbnRzUmVzcG9uc2USNQoEbWV0YRgBIAEoCzIhLmdhZWEubG9jYWxhY2'
    'Nlc3MudjEuUmVzcG9uc2VNZXRhUgRtZXRhEj8KBmdyYW50cxgCIAMoCzInLmdhZWEubG9jYWxh'
    'Y2Nlc3MudjEuRm9sZGVyR3JhbnRTdW1tYXJ5UgZncmFudHM=');

@$core.Deprecated('Use revokeFolderGrantRequestDescriptor instead')
const RevokeFolderGrantRequest$json = {
  '1': 'RevokeFolderGrantRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'grant_id', '3': 3, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'reason', '3': 4, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `RevokeFolderGrantRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeFolderGrantRequestDescriptor = $convert.base64Decode(
    'ChhSZXZva2VGb2xkZXJHcmFudFJlcXVlc3QSNAoEbWV0YRgBIAEoCzIgLmdhZWEubG9jYWxhY2'
    'Nlc3MudjEuUmVxdWVzdE1ldGFSBG1ldGESGwoJb2ZmaWNlX2lkGAIgASgJUghvZmZpY2VJZBIZ'
    'CghncmFudF9pZBgDIAEoCVIHZ3JhbnRJZBIWCgZyZWFzb24YBCABKAlSBnJlYXNvbg==');

@$core.Deprecated('Use revokeFolderGrantResponseDescriptor instead')
const RevokeFolderGrantResponse$json = {
  '1': 'RevokeFolderGrantResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.FolderGrantState',
      '10': 'state'
    },
    {
      '1': 'revoked_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'revokedAt'
    },
    {'1': 'local_audit_ref', '3': 4, '4': 1, '5': 9, '10': 'localAuditRef'},
  ],
};

/// Descriptor for `RevokeFolderGrantResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List revokeFolderGrantResponseDescriptor = $convert.base64Decode(
    'ChlSZXZva2VGb2xkZXJHcmFudFJlc3BvbnNlEjUKBG1ldGEYASABKAsyIS5nYWVhLmxvY2FsYW'
    'NjZXNzLnYxLlJlc3BvbnNlTWV0YVIEbWV0YRI7CgVzdGF0ZRgCIAEoDjIlLmdhZWEubG9jYWxh'
    'Y2Nlc3MudjEuRm9sZGVyR3JhbnRTdGF0ZVIFc3RhdGUSOQoKcmV2b2tlZF9hdBgDIAEoCzIaLm'
    'dvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXJldm9rZWRBdBImCg9sb2NhbF9hdWRpdF9yZWYY'
    'BCABKAlSDWxvY2FsQXVkaXRSZWY=');

@$core.Deprecated('Use changeSetEntryDescriptor instead')
const ChangeSetEntry$json = {
  '1': 'ChangeSetEntry',
  '2': [
    {'1': 'logical_path', '3': 1, '4': 1, '5': 9, '10': 'logicalPath'},
    {
      '1': 'operation',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.WritebackOperation',
      '10': 'operation'
    },
    {
      '1': 'from_logical_path',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'fromLogicalPath',
      '17': true
    },
    {
      '1': 'expected_before_hash',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'expectedBeforeHash',
      '17': true
    },
    {
      '1': 'content',
      '3': 5,
      '4': 1,
      '5': 12,
      '9': 2,
      '10': 'content',
      '17': true
    },
    {
      '1': 'media_type',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'mediaType',
      '17': true
    },
  ],
  '8': [
    {'1': '_from_logical_path'},
    {'1': '_expected_before_hash'},
    {'1': '_content'},
    {'1': '_media_type'},
  ],
};

/// Descriptor for `ChangeSetEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List changeSetEntryDescriptor = $convert.base64Decode(
    'Cg5DaGFuZ2VTZXRFbnRyeRIhCgxsb2dpY2FsX3BhdGgYASABKAlSC2xvZ2ljYWxQYXRoEkUKCW'
    '9wZXJhdGlvbhgCIAEoDjInLmdhZWEubG9jYWxhY2Nlc3MudjEuV3JpdGViYWNrT3BlcmF0aW9u'
    'UglvcGVyYXRpb24SLwoRZnJvbV9sb2dpY2FsX3BhdGgYAyABKAlIAFIPZnJvbUxvZ2ljYWxQYX'
    'RoiAEBEjUKFGV4cGVjdGVkX2JlZm9yZV9oYXNoGAQgASgJSAFSEmV4cGVjdGVkQmVmb3JlSGFz'
    'aIgBARIdCgdjb250ZW50GAUgASgMSAJSB2NvbnRlbnSIAQESIgoKbWVkaWFfdHlwZRgGIAEoCU'
    'gDUgltZWRpYVR5cGWIAQFCFAoSX2Zyb21fbG9naWNhbF9wYXRoQhcKFV9leHBlY3RlZF9iZWZv'
    'cmVfaGFzaEIKCghfY29udGVudEINCgtfbWVkaWFfdHlwZQ==');

@$core.Deprecated('Use prepareWritebackRequestDescriptor instead')
const PrepareWritebackRequest$json = {
  '1': 'PrepareWritebackRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'intent_id', '3': 3, '4': 1, '5': 9, '10': 'intentId'},
    {'1': 'grant_id', '3': 4, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'base_revision', '3': 5, '4': 1, '5': 9, '10': 'baseRevision'},
    {'1': 'change_set_hash', '3': 6, '4': 1, '5': 9, '10': 'changeSetHash'},
    {
      '1': 'entries',
      '3': 7,
      '4': 3,
      '5': 11,
      '6': '.gaea.localaccess.v1.ChangeSetEntry',
      '10': 'entries'
    },
    {'1': 'operation_ticket', '3': 8, '4': 1, '5': 9, '10': 'operationTicket'},
  ],
};

/// Descriptor for `PrepareWritebackRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List prepareWritebackRequestDescriptor = $convert.base64Decode(
    'ChdQcmVwYXJlV3JpdGViYWNrUmVxdWVzdBI0CgRtZXRhGAEgASgLMiAuZ2FlYS5sb2NhbGFjY2'
    'Vzcy52MS5SZXF1ZXN0TWV0YVIEbWV0YRIbCglvZmZpY2VfaWQYAiABKAlSCG9mZmljZUlkEhsK'
    'CWludGVudF9pZBgDIAEoCVIIaW50ZW50SWQSGQoIZ3JhbnRfaWQYBCABKAlSB2dyYW50SWQSIw'
    'oNYmFzZV9yZXZpc2lvbhgFIAEoCVIMYmFzZVJldmlzaW9uEiYKD2NoYW5nZV9zZXRfaGFzaBgG'
    'IAEoCVINY2hhbmdlU2V0SGFzaBI9CgdlbnRyaWVzGAcgAygLMiMuZ2FlYS5sb2NhbGFjY2Vzcy'
    '52MS5DaGFuZ2VTZXRFbnRyeVIHZW50cmllcxIpChBvcGVyYXRpb25fdGlja2V0GAggASgJUg9v'
    'cGVyYXRpb25UaWNrZXQ=');

@$core.Deprecated('Use writebackCountsDescriptor instead')
const WritebackCounts$json = {
  '1': 'WritebackCounts',
  '2': [
    {'1': 'created', '3': 1, '4': 1, '5': 13, '10': 'created'},
    {'1': 'modified', '3': 2, '4': 1, '5': 13, '10': 'modified'},
    {'1': 'moved', '3': 3, '4': 1, '5': 13, '10': 'moved'},
    {'1': 'deleted', '3': 4, '4': 1, '5': 13, '10': 'deleted'},
  ],
};

/// Descriptor for `WritebackCounts`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List writebackCountsDescriptor = $convert.base64Decode(
    'Cg9Xcml0ZWJhY2tDb3VudHMSGAoHY3JlYXRlZBgBIAEoDVIHY3JlYXRlZBIaCghtb2RpZmllZB'
    'gCIAEoDVIIbW9kaWZpZWQSFAoFbW92ZWQYAyABKA1SBW1vdmVkEhgKB2RlbGV0ZWQYBCABKA1S'
    'B2RlbGV0ZWQ=');

@$core.Deprecated('Use writebackPreviewEntryDescriptor instead')
const WritebackPreviewEntry$json = {
  '1': 'WritebackPreviewEntry',
  '2': [
    {'1': 'logical_path', '3': 1, '4': 1, '5': 9, '10': 'logicalPath'},
    {
      '1': 'operation',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.WritebackOperation',
      '10': 'operation'
    },
    {
      '1': 'from_logical_path',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'fromLogicalPath',
      '17': true
    },
    {
      '1': 'before_hash',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'beforeHash',
      '17': true
    },
    {
      '1': 'after_hash',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'afterHash',
      '17': true
    },
    {'1': 'media_type', '3': 6, '4': 1, '5': 9, '10': 'mediaType'},
    {'1': 'size', '3': 7, '4': 1, '5': 3, '10': 'size'},
    {
      '1': 'text_diff',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'textDiff',
      '17': true
    },
    {
      '1': 'diff_ref',
      '3': 9,
      '4': 1,
      '5': 9,
      '9': 4,
      '10': 'diffRef',
      '17': true
    },
  ],
  '8': [
    {'1': '_from_logical_path'},
    {'1': '_before_hash'},
    {'1': '_after_hash'},
    {'1': '_text_diff'},
    {'1': '_diff_ref'},
  ],
};

/// Descriptor for `WritebackPreviewEntry`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List writebackPreviewEntryDescriptor = $convert.base64Decode(
    'ChVXcml0ZWJhY2tQcmV2aWV3RW50cnkSIQoMbG9naWNhbF9wYXRoGAEgASgJUgtsb2dpY2FsUG'
    'F0aBJFCglvcGVyYXRpb24YAiABKA4yJy5nYWVhLmxvY2FsYWNjZXNzLnYxLldyaXRlYmFja09w'
    'ZXJhdGlvblIJb3BlcmF0aW9uEi8KEWZyb21fbG9naWNhbF9wYXRoGAMgASgJSABSD2Zyb21Mb2'
    'dpY2FsUGF0aIgBARIkCgtiZWZvcmVfaGFzaBgEIAEoCUgBUgpiZWZvcmVIYXNoiAEBEiIKCmFm'
    'dGVyX2hhc2gYBSABKAlIAlIJYWZ0ZXJIYXNoiAEBEh0KCm1lZGlhX3R5cGUYBiABKAlSCW1lZG'
    'lhVHlwZRISCgRzaXplGAcgASgDUgRzaXplEiAKCXRleHRfZGlmZhgIIAEoCUgDUgh0ZXh0RGlm'
    'ZogBARIeCghkaWZmX3JlZhgJIAEoCUgEUgdkaWZmUmVmiAEBQhQKEl9mcm9tX2xvZ2ljYWxfcG'
    'F0aEIOCgxfYmVmb3JlX2hhc2hCDQoLX2FmdGVyX2hhc2hCDAoKX3RleHRfZGlmZkILCglfZGlm'
    'Zl9yZWY=');

@$core.Deprecated('Use prepareWritebackResponseDescriptor instead')
const PrepareWritebackResponse$json = {
  '1': 'PrepareWritebackResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {'1': 'preview_id', '3': 2, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'preview_digest', '3': 3, '4': 1, '5': 9, '10': 'previewDigest'},
    {'1': 'version', '3': 4, '4': 1, '5': 4, '10': 'version'},
    {
      '1': 'counts',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.WritebackCounts',
      '10': 'counts'
    },
    {
      '1': 'first_page',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.gaea.localaccess.v1.WritebackPreviewEntry',
      '10': 'firstPage'
    },
    {
      '1': 'next_cursor',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'nextCursor',
      '17': true
    },
    {'1': 'operation_id', '3': 8, '4': 1, '5': 9, '10': 'operationId'},
  ],
  '8': [
    {'1': '_next_cursor'},
  ],
};

/// Descriptor for `PrepareWritebackResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List prepareWritebackResponseDescriptor = $convert.base64Decode(
    'ChhQcmVwYXJlV3JpdGViYWNrUmVzcG9uc2USNQoEbWV0YRgBIAEoCzIhLmdhZWEubG9jYWxhY2'
    'Nlc3MudjEuUmVzcG9uc2VNZXRhUgRtZXRhEh0KCnByZXZpZXdfaWQYAiABKAlSCXByZXZpZXdJ'
    'ZBIlCg5wcmV2aWV3X2RpZ2VzdBgDIAEoCVINcHJldmlld0RpZ2VzdBIYCgd2ZXJzaW9uGAQgAS'
    'gEUgd2ZXJzaW9uEjwKBmNvdW50cxgFIAEoCzIkLmdhZWEubG9jYWxhY2Nlc3MudjEuV3JpdGVi'
    'YWNrQ291bnRzUgZjb3VudHMSSQoKZmlyc3RfcGFnZRgGIAMoCzIqLmdhZWEubG9jYWxhY2Nlc3'
    'MudjEuV3JpdGViYWNrUHJldmlld0VudHJ5UglmaXJzdFBhZ2USJAoLbmV4dF9jdXJzb3IYByAB'
    'KAlIAFIKbmV4dEN1cnNvcogBARIhCgxvcGVyYXRpb25faWQYCCABKAlSC29wZXJhdGlvbklkQg'
    '4KDF9uZXh0X2N1cnNvcg==');

@$core.Deprecated('Use getWritebackPreviewRequestDescriptor instead')
const GetWritebackPreviewRequest$json = {
  '1': 'GetWritebackPreviewRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'preview_id', '3': 2, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'cursor', '3': 3, '4': 1, '5': 9, '9': 0, '10': 'cursor', '17': true},
    {'1': 'page_size', '3': 4, '4': 1, '5': 13, '10': 'pageSize'},
  ],
  '8': [
    {'1': '_cursor'},
  ],
};

/// Descriptor for `GetWritebackPreviewRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getWritebackPreviewRequestDescriptor = $convert.base64Decode(
    'ChpHZXRXcml0ZWJhY2tQcmV2aWV3UmVxdWVzdBI0CgRtZXRhGAEgASgLMiAuZ2FlYS5sb2NhbG'
    'FjY2Vzcy52MS5SZXF1ZXN0TWV0YVIEbWV0YRIdCgpwcmV2aWV3X2lkGAIgASgJUglwcmV2aWV3'
    'SWQSGwoGY3Vyc29yGAMgASgJSABSBmN1cnNvcogBARIbCglwYWdlX3NpemUYBCABKA1SCHBhZ2'
    'VTaXplQgkKB19jdXJzb3I=');

@$core.Deprecated('Use getWritebackPreviewResponseDescriptor instead')
const GetWritebackPreviewResponse$json = {
  '1': 'GetWritebackPreviewResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'entries',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.gaea.localaccess.v1.WritebackPreviewEntry',
      '10': 'entries'
    },
    {
      '1': 'next_cursor',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'nextCursor',
      '17': true
    },
  ],
  '8': [
    {'1': '_next_cursor'},
  ],
};

/// Descriptor for `GetWritebackPreviewResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getWritebackPreviewResponseDescriptor = $convert.base64Decode(
    'ChtHZXRXcml0ZWJhY2tQcmV2aWV3UmVzcG9uc2USNQoEbWV0YRgBIAEoCzIhLmdhZWEubG9jYW'
    'xhY2Nlc3MudjEuUmVzcG9uc2VNZXRhUgRtZXRhEkQKB2VudHJpZXMYAiADKAsyKi5nYWVhLmxv'
    'Y2FsYWNjZXNzLnYxLldyaXRlYmFja1ByZXZpZXdFbnRyeVIHZW50cmllcxIkCgtuZXh0X2N1cn'
    'NvchgDIAEoCUgAUgpuZXh0Q3Vyc29yiAEBQg4KDF9uZXh0X2N1cnNvcg==');

@$core.Deprecated('Use applyWritebackRequestDescriptor instead')
const ApplyWritebackRequest$json = {
  '1': 'ApplyWritebackRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {'1': 'intent_id', '3': 3, '4': 1, '5': 9, '10': 'intentId'},
    {'1': 'grant_id', '3': 4, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'preview_id', '3': 5, '4': 1, '5': 9, '10': 'previewId'},
    {'1': 'preview_version', '3': 6, '4': 1, '5': 4, '10': 'previewVersion'},
    {'1': 'apply_ticket', '3': 7, '4': 1, '5': 9, '10': 'applyTicket'},
    {'1': 'operation_id', '3': 8, '4': 1, '5': 9, '10': 'operationId'},
  ],
};

/// Descriptor for `ApplyWritebackRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List applyWritebackRequestDescriptor = $convert.base64Decode(
    'ChVBcHBseVdyaXRlYmFja1JlcXVlc3QSNAoEbWV0YRgBIAEoCzIgLmdhZWEubG9jYWxhY2Nlc3'
    'MudjEuUmVxdWVzdE1ldGFSBG1ldGESGwoJb2ZmaWNlX2lkGAIgASgJUghvZmZpY2VJZBIbCglp'
    'bnRlbnRfaWQYAyABKAlSCGludGVudElkEhkKCGdyYW50X2lkGAQgASgJUgdncmFudElkEh0KCn'
    'ByZXZpZXdfaWQYBSABKAlSCXByZXZpZXdJZBInCg9wcmV2aWV3X3ZlcnNpb24YBiABKARSDnBy'
    'ZXZpZXdWZXJzaW9uEiEKDGFwcGx5X3RpY2tldBgHIAEoCVILYXBwbHlUaWNrZXQSIQoMb3Blcm'
    'F0aW9uX2lkGAggASgJUgtvcGVyYXRpb25JZA==');

@$core.Deprecated('Use applyWritebackResponseDescriptor instead')
const ApplyWritebackResponse$json = {
  '1': 'ApplyWritebackResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'result',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.WritebackResult',
      '10': 'result'
    },
    {'1': 'result_digest', '3': 3, '4': 1, '5': 9, '10': 'resultDigest'},
    {'1': 'safe_summary', '3': 4, '4': 1, '5': 9, '10': 'safeSummary'},
    {'1': 'local_audit_ref', '3': 5, '4': 1, '5': 9, '10': 'localAuditRef'},
  ],
};

/// Descriptor for `ApplyWritebackResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List applyWritebackResponseDescriptor = $convert.base64Decode(
    'ChZBcHBseVdyaXRlYmFja1Jlc3BvbnNlEjUKBG1ldGEYASABKAsyIS5nYWVhLmxvY2FsYWNjZX'
    'NzLnYxLlJlc3BvbnNlTWV0YVIEbWV0YRI8CgZyZXN1bHQYAiABKA4yJC5nYWVhLmxvY2FsYWNj'
    'ZXNzLnYxLldyaXRlYmFja1Jlc3VsdFIGcmVzdWx0EiMKDXJlc3VsdF9kaWdlc3QYAyABKAlSDH'
    'Jlc3VsdERpZ2VzdBIhCgxzYWZlX3N1bW1hcnkYBCABKAlSC3NhZmVTdW1tYXJ5EiYKD2xvY2Fs'
    'X2F1ZGl0X3JlZhgFIAEoCVINbG9jYWxBdWRpdFJlZg==');

@$core.Deprecated('Use cancelLocalOperationRequestDescriptor instead')
const CancelLocalOperationRequest$json = {
  '1': 'CancelLocalOperationRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'operation_id', '3': 2, '4': 1, '5': 9, '10': 'operationId'},
  ],
};

/// Descriptor for `CancelLocalOperationRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelLocalOperationRequestDescriptor =
    $convert.base64Decode(
        'ChtDYW5jZWxMb2NhbE9wZXJhdGlvblJlcXVlc3QSNAoEbWV0YRgBIAEoCzIgLmdhZWEubG9jYW'
        'xhY2Nlc3MudjEuUmVxdWVzdE1ldGFSBG1ldGESIQoMb3BlcmF0aW9uX2lkGAIgASgJUgtvcGVy'
        'YXRpb25JZA==');

@$core.Deprecated('Use cancelLocalOperationResponseDescriptor instead')
const CancelLocalOperationResponse$json = {
  '1': 'CancelLocalOperationResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.gaea.localaccess.v1.LocalOperationState',
      '10': 'state'
    },
  ],
};

/// Descriptor for `CancelLocalOperationResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List cancelLocalOperationResponseDescriptor =
    $convert.base64Decode(
        'ChxDYW5jZWxMb2NhbE9wZXJhdGlvblJlc3BvbnNlEjUKBG1ldGEYASABKAsyIS5nYWVhLmxvY2'
        'FsYWNjZXNzLnYxLlJlc3BvbnNlTWV0YVIEbWV0YRI+CgVzdGF0ZRgCIAEoDjIoLmdhZWEubG9j'
        'YWxhY2Nlc3MudjEuTG9jYWxPcGVyYXRpb25TdGF0ZVIFc3RhdGU=');

@$core.Deprecated('Use getLocalAuditSummaryRequestDescriptor instead')
const GetLocalAuditSummaryRequest$json = {
  '1': 'GetLocalAuditSummaryRequest',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.RequestMeta',
      '10': 'meta'
    },
    {'1': 'office_id', '3': 2, '4': 1, '5': 9, '10': 'officeId'},
    {
      '1': 'work_context_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'workContextId',
      '17': true
    },
    {
      '1': 'grant_id',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'grantId',
      '17': true
    },
    {
      '1': 'intent_id',
      '3': 5,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'intentId',
      '17': true
    },
    {'1': 'cursor', '3': 6, '4': 1, '5': 9, '9': 3, '10': 'cursor', '17': true},
    {'1': 'page_size', '3': 7, '4': 1, '5': 13, '10': 'pageSize'},
  ],
  '8': [
    {'1': '_work_context_id'},
    {'1': '_grant_id'},
    {'1': '_intent_id'},
    {'1': '_cursor'},
  ],
};

/// Descriptor for `GetLocalAuditSummaryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getLocalAuditSummaryRequestDescriptor = $convert.base64Decode(
    'ChtHZXRMb2NhbEF1ZGl0U3VtbWFyeVJlcXVlc3QSNAoEbWV0YRgBIAEoCzIgLmdhZWEubG9jYW'
    'xhY2Nlc3MudjEuUmVxdWVzdE1ldGFSBG1ldGESGwoJb2ZmaWNlX2lkGAIgASgJUghvZmZpY2VJ'
    'ZBIrCg93b3JrX2NvbnRleHRfaWQYAyABKAlIAFINd29ya0NvbnRleHRJZIgBARIeCghncmFudF'
    '9pZBgEIAEoCUgBUgdncmFudElkiAEBEiAKCWludGVudF9pZBgFIAEoCUgCUghpbnRlbnRJZIgB'
    'ARIbCgZjdXJzb3IYBiABKAlIA1IGY3Vyc29yiAEBEhsKCXBhZ2Vfc2l6ZRgHIAEoDVIIcGFnZV'
    'NpemVCEgoQX3dvcmtfY29udGV4dF9pZEILCglfZ3JhbnRfaWRCDAoKX2ludGVudF9pZEIJCgdf'
    'Y3Vyc29y');

@$core.Deprecated('Use localAuditRowDescriptor instead')
const LocalAuditRow$json = {
  '1': 'LocalAuditRow',
  '2': [
    {'1': 'audit_id', '3': 1, '4': 1, '5': 9, '10': 'auditId'},
    {'1': 'trace_id', '3': 2, '4': 1, '5': 9, '10': 'traceId'},
    {'1': 'action', '3': 3, '4': 1, '5': 9, '10': 'action'},
    {'1': 'result', '3': 4, '4': 1, '5': 9, '10': 'result'},
    {'1': 'office_id', '3': 5, '4': 1, '5': 9, '10': 'officeId'},
    {
      '1': 'work_context_id',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'workContextId',
      '17': true
    },
    {
      '1': 'grant_id',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 1,
      '10': 'grantId',
      '17': true
    },
    {
      '1': 'intent_id',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 2,
      '10': 'intentId',
      '17': true
    },
    {'1': 'safe_summary', '3': 9, '4': 1, '5': 9, '10': 'safeSummary'},
    {
      '1': 'occurred_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'occurredAt'
    },
  ],
  '8': [
    {'1': '_work_context_id'},
    {'1': '_grant_id'},
    {'1': '_intent_id'},
  ],
};

/// Descriptor for `LocalAuditRow`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List localAuditRowDescriptor = $convert.base64Decode(
    'Cg1Mb2NhbEF1ZGl0Um93EhkKCGF1ZGl0X2lkGAEgASgJUgdhdWRpdElkEhkKCHRyYWNlX2lkGA'
    'IgASgJUgd0cmFjZUlkEhYKBmFjdGlvbhgDIAEoCVIGYWN0aW9uEhYKBnJlc3VsdBgEIAEoCVIG'
    'cmVzdWx0EhsKCW9mZmljZV9pZBgFIAEoCVIIb2ZmaWNlSWQSKwoPd29ya19jb250ZXh0X2lkGA'
    'YgASgJSABSDXdvcmtDb250ZXh0SWSIAQESHgoIZ3JhbnRfaWQYByABKAlIAVIHZ3JhbnRJZIgB'
    'ARIgCglpbnRlbnRfaWQYCCABKAlIAlIIaW50ZW50SWSIAQESIQoMc2FmZV9zdW1tYXJ5GAkgAS'
    'gJUgtzYWZlU3VtbWFyeRI7CgtvY2N1cnJlZF9hdBgKIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5U'
    'aW1lc3RhbXBSCm9jY3VycmVkQXRCEgoQX3dvcmtfY29udGV4dF9pZEILCglfZ3JhbnRfaWRCDA'
    'oKX2ludGVudF9pZA==');

@$core.Deprecated('Use getLocalAuditSummaryResponseDescriptor instead')
const GetLocalAuditSummaryResponse$json = {
  '1': 'GetLocalAuditSummaryResponse',
  '2': [
    {
      '1': 'meta',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.gaea.localaccess.v1.ResponseMeta',
      '10': 'meta'
    },
    {
      '1': 'rows',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.gaea.localaccess.v1.LocalAuditRow',
      '10': 'rows'
    },
    {
      '1': 'next_cursor',
      '3': 3,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'nextCursor',
      '17': true
    },
  ],
  '8': [
    {'1': '_next_cursor'},
  ],
};

/// Descriptor for `GetLocalAuditSummaryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getLocalAuditSummaryResponseDescriptor = $convert.base64Decode(
    'ChxHZXRMb2NhbEF1ZGl0U3VtbWFyeVJlc3BvbnNlEjUKBG1ldGEYASABKAsyIS5nYWVhLmxvY2'
    'FsYWNjZXNzLnYxLlJlc3BvbnNlTWV0YVIEbWV0YRI2CgRyb3dzGAIgAygLMiIuZ2FlYS5sb2Nh'
    'bGFjY2Vzcy52MS5Mb2NhbEF1ZGl0Um93UgRyb3dzEiQKC25leHRfY3Vyc29yGAMgASgJSABSCm'
    '5leHRDdXJzb3KIAQFCDgoMX25leHRfY3Vyc29y');
