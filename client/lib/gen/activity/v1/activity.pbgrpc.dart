// This is a generated file - do not edit.
//
// Generated from activity/v1/activity.proto.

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

import 'activity.pb.dart' as $0;

export 'activity.pb.dart';

@$pb.GrpcServiceName('activity.v1.ActivityService')
class ActivityServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ActivityServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.Membership> createGroup(
    $0.CreateGroupRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createGroup, request, options: options);
  }

  $grpc.ResponseFuture<$0.Membership> joinGroup(
    $0.JoinGroupRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$joinGroup, request, options: options);
  }

  $grpc.ResponseStream<$0.GroupSnapshot> watchGroup(
    $0.WatchGroupRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$watchGroup, $async.Stream.fromIterable([request]),
        options: options);
  }

  $grpc.ResponseFuture<$0.GroupSnapshot> addActivity(
    $0.AddActivityRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$addActivity, request, options: options);
  }

  $grpc.ResponseFuture<$0.Invite> rotateInvite(
    $0.RotateInviteRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$rotateInvite, request, options: options);
  }

  // method descriptors

  static final _$createGroup =
      $grpc.ClientMethod<$0.CreateGroupRequest, $0.Membership>(
          '/activity.v1.ActivityService/CreateGroup',
          ($0.CreateGroupRequest value) => value.writeToBuffer(),
          $0.Membership.fromBuffer);
  static final _$joinGroup =
      $grpc.ClientMethod<$0.JoinGroupRequest, $0.Membership>(
          '/activity.v1.ActivityService/JoinGroup',
          ($0.JoinGroupRequest value) => value.writeToBuffer(),
          $0.Membership.fromBuffer);
  static final _$watchGroup =
      $grpc.ClientMethod<$0.WatchGroupRequest, $0.GroupSnapshot>(
          '/activity.v1.ActivityService/WatchGroup',
          ($0.WatchGroupRequest value) => value.writeToBuffer(),
          $0.GroupSnapshot.fromBuffer);
  static final _$addActivity =
      $grpc.ClientMethod<$0.AddActivityRequest, $0.GroupSnapshot>(
          '/activity.v1.ActivityService/AddActivity',
          ($0.AddActivityRequest value) => value.writeToBuffer(),
          $0.GroupSnapshot.fromBuffer);
  static final _$rotateInvite =
      $grpc.ClientMethod<$0.RotateInviteRequest, $0.Invite>(
          '/activity.v1.ActivityService/RotateInvite',
          ($0.RotateInviteRequest value) => value.writeToBuffer(),
          $0.Invite.fromBuffer);
}

@$pb.GrpcServiceName('activity.v1.ActivityService')
abstract class ActivityServiceBase extends $grpc.Service {
  $core.String get $name => 'activity.v1.ActivityService';

  ActivityServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.CreateGroupRequest, $0.Membership>(
        'CreateGroup',
        createGroup_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateGroupRequest.fromBuffer(value),
        ($0.Membership value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.JoinGroupRequest, $0.Membership>(
        'JoinGroup',
        joinGroup_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.JoinGroupRequest.fromBuffer(value),
        ($0.Membership value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.WatchGroupRequest, $0.GroupSnapshot>(
        'WatchGroup',
        watchGroup_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.WatchGroupRequest.fromBuffer(value),
        ($0.GroupSnapshot value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.AddActivityRequest, $0.GroupSnapshot>(
        'AddActivity',
        addActivity_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.AddActivityRequest.fromBuffer(value),
        ($0.GroupSnapshot value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.RotateInviteRequest, $0.Invite>(
        'RotateInvite',
        rotateInvite_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.RotateInviteRequest.fromBuffer(value),
        ($0.Invite value) => value.writeToBuffer()));
  }

  $async.Future<$0.Membership> createGroup_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateGroupRequest> $request) async {
    return createGroup($call, await $request);
  }

  $async.Future<$0.Membership> createGroup(
      $grpc.ServiceCall call, $0.CreateGroupRequest request);

  $async.Future<$0.Membership> joinGroup_Pre($grpc.ServiceCall $call,
      $async.Future<$0.JoinGroupRequest> $request) async {
    return joinGroup($call, await $request);
  }

  $async.Future<$0.Membership> joinGroup(
      $grpc.ServiceCall call, $0.JoinGroupRequest request);

  $async.Stream<$0.GroupSnapshot> watchGroup_Pre($grpc.ServiceCall $call,
      $async.Future<$0.WatchGroupRequest> $request) async* {
    yield* watchGroup($call, await $request);
  }

  $async.Stream<$0.GroupSnapshot> watchGroup(
      $grpc.ServiceCall call, $0.WatchGroupRequest request);

  $async.Future<$0.GroupSnapshot> addActivity_Pre($grpc.ServiceCall $call,
      $async.Future<$0.AddActivityRequest> $request) async {
    return addActivity($call, await $request);
  }

  $async.Future<$0.GroupSnapshot> addActivity(
      $grpc.ServiceCall call, $0.AddActivityRequest request);

  $async.Future<$0.Invite> rotateInvite_Pre($grpc.ServiceCall $call,
      $async.Future<$0.RotateInviteRequest> $request) async {
    return rotateInvite($call, await $request);
  }

  $async.Future<$0.Invite> rotateInvite(
      $grpc.ServiceCall call, $0.RotateInviteRequest request);
}
