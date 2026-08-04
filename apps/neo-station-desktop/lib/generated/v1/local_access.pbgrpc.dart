// This is a generated file - do not edit.
//
// Generated from v1/local_access.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'local_access.pb.dart' as $0;

export 'local_access.pb.dart';

/// LocalAccess is available only to the signed desktop client through a
/// current-user Unix domain socket or Windows named pipe. No response exposes
/// an absolute filesystem path.
@$pb.GrpcServiceName('gaea.localaccess.v1.LocalAccess')
class LocalAccessClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  LocalAccessClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetHostStatusResponse> getHostStatus(
    $0.GetHostStatusRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getHostStatus, request, options: options);
  }

  $grpc.ResponseFuture<$0.SelectFolderResponse> selectFolder(
    $0.SelectFolderRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$selectFolder, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateFolderGrantResponse> createFolderGrant(
    $0.CreateFolderGrantRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createFolderGrant, request, options: options);
  }

  $grpc.ResponseFuture<$0.ListFolderGrantsResponse> listFolderGrants(
    $0.ListFolderGrantsRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$listFolderGrants, request, options: options);
  }

  $grpc.ResponseFuture<$0.RevokeFolderGrantResponse> revokeFolderGrant(
    $0.RevokeFolderGrantRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$revokeFolderGrant, request, options: options);
  }

  $grpc.ResponseFuture<$0.PrepareWritebackResponse> prepareWriteback(
    $0.PrepareWritebackRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$prepareWriteback, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetWritebackPreviewResponse> getWritebackPreview(
    $0.GetWritebackPreviewRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getWritebackPreview, request, options: options);
  }

  $grpc.ResponseFuture<$0.ApplyWritebackResponse> applyWriteback(
    $0.ApplyWritebackRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$applyWriteback, request, options: options);
  }

  $grpc.ResponseFuture<$0.CancelLocalOperationResponse> cancelLocalOperation(
    $0.CancelLocalOperationRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$cancelLocalOperation, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetLocalAuditSummaryResponse> getLocalAuditSummary(
    $0.GetLocalAuditSummaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getLocalAuditSummary, request, options: options);
  }

  // method descriptors

  static final _$getHostStatus =
      $grpc.ClientMethod<$0.GetHostStatusRequest, $0.GetHostStatusResponse>(
          '/gaea.localaccess.v1.LocalAccess/GetHostStatus',
          ($0.GetHostStatusRequest value) => value.writeToBuffer(),
          $0.GetHostStatusResponse.fromBuffer);
  static final _$selectFolder =
      $grpc.ClientMethod<$0.SelectFolderRequest, $0.SelectFolderResponse>(
          '/gaea.localaccess.v1.LocalAccess/SelectFolder',
          ($0.SelectFolderRequest value) => value.writeToBuffer(),
          $0.SelectFolderResponse.fromBuffer);
  static final _$createFolderGrant = $grpc.ClientMethod<
          $0.CreateFolderGrantRequest, $0.CreateFolderGrantResponse>(
      '/gaea.localaccess.v1.LocalAccess/CreateFolderGrant',
      ($0.CreateFolderGrantRequest value) => value.writeToBuffer(),
      $0.CreateFolderGrantResponse.fromBuffer);
  static final _$listFolderGrants = $grpc.ClientMethod<
          $0.ListFolderGrantsRequest, $0.ListFolderGrantsResponse>(
      '/gaea.localaccess.v1.LocalAccess/ListFolderGrants',
      ($0.ListFolderGrantsRequest value) => value.writeToBuffer(),
      $0.ListFolderGrantsResponse.fromBuffer);
  static final _$revokeFolderGrant = $grpc.ClientMethod<
          $0.RevokeFolderGrantRequest, $0.RevokeFolderGrantResponse>(
      '/gaea.localaccess.v1.LocalAccess/RevokeFolderGrant',
      ($0.RevokeFolderGrantRequest value) => value.writeToBuffer(),
      $0.RevokeFolderGrantResponse.fromBuffer);
  static final _$prepareWriteback = $grpc.ClientMethod<
          $0.PrepareWritebackRequest, $0.PrepareWritebackResponse>(
      '/gaea.localaccess.v1.LocalAccess/PrepareWriteback',
      ($0.PrepareWritebackRequest value) => value.writeToBuffer(),
      $0.PrepareWritebackResponse.fromBuffer);
  static final _$getWritebackPreview = $grpc.ClientMethod<
          $0.GetWritebackPreviewRequest, $0.GetWritebackPreviewResponse>(
      '/gaea.localaccess.v1.LocalAccess/GetWritebackPreview',
      ($0.GetWritebackPreviewRequest value) => value.writeToBuffer(),
      $0.GetWritebackPreviewResponse.fromBuffer);
  static final _$applyWriteback =
      $grpc.ClientMethod<$0.ApplyWritebackRequest, $0.ApplyWritebackResponse>(
          '/gaea.localaccess.v1.LocalAccess/ApplyWriteback',
          ($0.ApplyWritebackRequest value) => value.writeToBuffer(),
          $0.ApplyWritebackResponse.fromBuffer);
  static final _$cancelLocalOperation = $grpc.ClientMethod<
          $0.CancelLocalOperationRequest, $0.CancelLocalOperationResponse>(
      '/gaea.localaccess.v1.LocalAccess/CancelLocalOperation',
      ($0.CancelLocalOperationRequest value) => value.writeToBuffer(),
      $0.CancelLocalOperationResponse.fromBuffer);
  static final _$getLocalAuditSummary = $grpc.ClientMethod<
          $0.GetLocalAuditSummaryRequest, $0.GetLocalAuditSummaryResponse>(
      '/gaea.localaccess.v1.LocalAccess/GetLocalAuditSummary',
      ($0.GetLocalAuditSummaryRequest value) => value.writeToBuffer(),
      $0.GetLocalAuditSummaryResponse.fromBuffer);
}

@$pb.GrpcServiceName('gaea.localaccess.v1.LocalAccess')
abstract class LocalAccessServiceBase extends $grpc.Service {
  $core.String get $name => 'gaea.localaccess.v1.LocalAccess';

  LocalAccessServiceBase() {
    $addMethod(
        $grpc.ServiceMethod<$0.GetHostStatusRequest, $0.GetHostStatusResponse>(
            'GetHostStatus',
            getHostStatus_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.GetHostStatusRequest.fromBuffer(value),
            ($0.GetHostStatusResponse value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.SelectFolderRequest, $0.SelectFolderResponse>(
            'SelectFolder',
            selectFolder_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.SelectFolderRequest.fromBuffer(value),
            ($0.SelectFolderResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateFolderGrantRequest,
            $0.CreateFolderGrantResponse>(
        'CreateFolderGrant',
        createFolderGrant_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateFolderGrantRequest.fromBuffer(value),
        ($0.CreateFolderGrantResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ListFolderGrantsRequest,
            $0.ListFolderGrantsResponse>(
        'ListFolderGrants',
        listFolderGrants_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ListFolderGrantsRequest.fromBuffer(value),
        ($0.ListFolderGrantsResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RevokeFolderGrantRequest,
            $0.RevokeFolderGrantResponse>(
        'RevokeFolderGrant',
        revokeFolderGrant_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RevokeFolderGrantRequest.fromBuffer(value),
        ($0.RevokeFolderGrantResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.PrepareWritebackRequest,
            $0.PrepareWritebackResponse>(
        'PrepareWriteback',
        prepareWriteback_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.PrepareWritebackRequest.fromBuffer(value),
        ($0.PrepareWritebackResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetWritebackPreviewRequest,
            $0.GetWritebackPreviewResponse>(
        'GetWritebackPreview',
        getWritebackPreview_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetWritebackPreviewRequest.fromBuffer(value),
        ($0.GetWritebackPreviewResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.ApplyWritebackRequest,
            $0.ApplyWritebackResponse>(
        'ApplyWriteback',
        applyWriteback_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.ApplyWritebackRequest.fromBuffer(value),
        ($0.ApplyWritebackResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CancelLocalOperationRequest,
            $0.CancelLocalOperationResponse>(
        'CancelLocalOperation',
        cancelLocalOperation_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CancelLocalOperationRequest.fromBuffer(value),
        ($0.CancelLocalOperationResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetLocalAuditSummaryRequest,
            $0.GetLocalAuditSummaryResponse>(
        'GetLocalAuditSummary',
        getLocalAuditSummary_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetLocalAuditSummaryRequest.fromBuffer(value),
        ($0.GetLocalAuditSummaryResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetHostStatusResponse> getHostStatus_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetHostStatusRequest> $request) async {
    return getHostStatus($call, await $request);
  }

  $async.Future<$0.GetHostStatusResponse> getHostStatus(
      $grpc.ServiceCall call, $0.GetHostStatusRequest request);

  $async.Future<$0.SelectFolderResponse> selectFolder_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.SelectFolderRequest> $request) async {
    return selectFolder($call, await $request);
  }

  $async.Future<$0.SelectFolderResponse> selectFolder(
      $grpc.ServiceCall call, $0.SelectFolderRequest request);

  $async.Future<$0.CreateFolderGrantResponse> createFolderGrant_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CreateFolderGrantRequest> $request) async {
    return createFolderGrant($call, await $request);
  }

  $async.Future<$0.CreateFolderGrantResponse> createFolderGrant(
      $grpc.ServiceCall call, $0.CreateFolderGrantRequest request);

  $async.Future<$0.ListFolderGrantsResponse> listFolderGrants_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ListFolderGrantsRequest> $request) async {
    return listFolderGrants($call, await $request);
  }

  $async.Future<$0.ListFolderGrantsResponse> listFolderGrants(
      $grpc.ServiceCall call, $0.ListFolderGrantsRequest request);

  $async.Future<$0.RevokeFolderGrantResponse> revokeFolderGrant_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.RevokeFolderGrantRequest> $request) async {
    return revokeFolderGrant($call, await $request);
  }

  $async.Future<$0.RevokeFolderGrantResponse> revokeFolderGrant(
      $grpc.ServiceCall call, $0.RevokeFolderGrantRequest request);

  $async.Future<$0.PrepareWritebackResponse> prepareWriteback_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.PrepareWritebackRequest> $request) async {
    return prepareWriteback($call, await $request);
  }

  $async.Future<$0.PrepareWritebackResponse> prepareWriteback(
      $grpc.ServiceCall call, $0.PrepareWritebackRequest request);

  $async.Future<$0.GetWritebackPreviewResponse> getWritebackPreview_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetWritebackPreviewRequest> $request) async {
    return getWritebackPreview($call, await $request);
  }

  $async.Future<$0.GetWritebackPreviewResponse> getWritebackPreview(
      $grpc.ServiceCall call, $0.GetWritebackPreviewRequest request);

  $async.Future<$0.ApplyWritebackResponse> applyWriteback_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.ApplyWritebackRequest> $request) async {
    return applyWriteback($call, await $request);
  }

  $async.Future<$0.ApplyWritebackResponse> applyWriteback(
      $grpc.ServiceCall call, $0.ApplyWritebackRequest request);

  $async.Future<$0.CancelLocalOperationResponse> cancelLocalOperation_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.CancelLocalOperationRequest> $request) async {
    return cancelLocalOperation($call, await $request);
  }

  $async.Future<$0.CancelLocalOperationResponse> cancelLocalOperation(
      $grpc.ServiceCall call, $0.CancelLocalOperationRequest request);

  $async.Future<$0.GetLocalAuditSummaryResponse> getLocalAuditSummary_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetLocalAuditSummaryRequest> $request) async {
    return getLocalAuditSummary($call, await $request);
  }

  $async.Future<$0.GetLocalAuditSummaryResponse> getLocalAuditSummary(
      $grpc.ServiceCall call, $0.GetLocalAuditSummaryRequest request);
}
