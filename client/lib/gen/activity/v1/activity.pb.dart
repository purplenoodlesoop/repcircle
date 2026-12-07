// This is a generated file - do not edit.
//
// Generated from activity/v1/activity.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'activity.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'activity.pbenum.dart';

class CreateGroupRequest extends $pb.GeneratedMessage {
  factory CreateGroupRequest({
    $core.String? groupName,
    $core.String? nickname,
    $core.String? timezone,
  }) {
    final result = CreateGroupRequest._();
    if (groupName != null) result.groupName = groupName;
    if (nickname != null) result.nickname = nickname;
    if (timezone != null) result.timezone = timezone;
    return result;
  }

  CreateGroupRequest._();

  factory CreateGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateGroupRequest()..mergeFromBuffer(data, registry);
  factory CreateGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      CreateGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: CreateGroupRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'groupName')
    ..aOS(2, _omitFieldNames ? '' : 'nickname')
    ..aOS(3, _omitFieldNames ? '' : 'timezone')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateGroupRequest copyWith(void Function(CreateGroupRequest) updates) =>
      super.copyWith((message) => updates(message as CreateGroupRequest))
          as CreateGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use CreateGroupRequest() / CreateGroupRequest.new instead')
  static CreateGroupRequest create() => CreateGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => CreateGroupRequest._();
  @$core.override
  CreateGroupRequest createEmptyInstance() => CreateGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static CreateGroupRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateGroupRequest>(
          CreateGroupRequest.$_createMessage);
  static CreateGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupName => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupName() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nickname => $_getSZ(1);
  @$pb.TagNumber(2)
  set nickname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNickname() => $_has(1);
  @$pb.TagNumber(2)
  void clearNickname() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get timezone => $_getSZ(2);
  @$pb.TagNumber(3)
  set timezone($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimezone() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimezone() => $_clearField(3);
}

class JoinGroupRequest extends $pb.GeneratedMessage {
  factory JoinGroupRequest({
    $core.String? invite,
    $core.String? nickname,
  }) {
    final result = JoinGroupRequest._();
    if (invite != null) result.invite = invite;
    if (nickname != null) result.nickname = nickname;
    return result;
  }

  JoinGroupRequest._();

  factory JoinGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JoinGroupRequest()..mergeFromBuffer(data, registry);
  factory JoinGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      JoinGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'JoinGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: JoinGroupRequest.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'invite')
    ..aOS(2, _omitFieldNames ? '' : 'nickname')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JoinGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  JoinGroupRequest copyWith(void Function(JoinGroupRequest) updates) =>
      super.copyWith((message) => updates(message as JoinGroupRequest))
          as JoinGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use JoinGroupRequest() / JoinGroupRequest.new instead')
  static JoinGroupRequest create() => JoinGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => JoinGroupRequest._();
  @$core.override
  JoinGroupRequest createEmptyInstance() => JoinGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static JoinGroupRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<JoinGroupRequest>(
          JoinGroupRequest.$_createMessage);
  static JoinGroupRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get invite => $_getSZ(0);
  @$pb.TagNumber(1)
  set invite($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInvite() => $_has(0);
  @$pb.TagNumber(1)
  void clearInvite() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nickname => $_getSZ(1);
  @$pb.TagNumber(2)
  set nickname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNickname() => $_has(1);
  @$pb.TagNumber(2)
  void clearNickname() => $_clearField(2);
}

/// Tokens are bearer capabilities. Membership tokens must never go in URLs.
class Membership extends $pb.GeneratedMessage {
  factory Membership({
    $core.String? groupId,
    $core.String? memberId,
    $core.String? token,
    $core.String? invite,
  }) {
    final result = Membership._();
    if (groupId != null) result.groupId = groupId;
    if (memberId != null) result.memberId = memberId;
    if (token != null) result.token = token;
    if (invite != null) result.invite = invite;
    return result;
  }

  Membership._();

  factory Membership.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Membership()..mergeFromBuffer(data, registry);
  factory Membership.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Membership()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Membership',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: Membership.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'groupId')
    ..aOS(2, _omitFieldNames ? '' : 'memberId')
    ..aOS(3, _omitFieldNames ? '' : 'token')
    ..aOS(4, _omitFieldNames ? '' : 'invite')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Membership clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Membership copyWith(void Function(Membership) updates) =>
      super.copyWith((message) => updates(message as Membership)) as Membership;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Membership() / Membership.new instead')
  static Membership create() => Membership._();
  static $pb.GeneratedMessage $_createMessage() => Membership._();
  @$core.override
  Membership createEmptyInstance() => Membership._();
  @$core.pragma('dart2js:noInline')
  static Membership getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Membership>(Membership.$_createMessage);
  static Membership? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupId => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get memberId => $_getSZ(1);
  @$pb.TagNumber(2)
  set memberId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMemberId() => $_has(1);
  @$pb.TagNumber(2)
  void clearMemberId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get token => $_getSZ(2);
  @$pb.TagNumber(3)
  set token($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearToken() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get invite => $_getSZ(3);
  @$pb.TagNumber(4)
  set invite($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInvite() => $_has(3);
  @$pb.TagNumber(4)
  void clearInvite() => $_clearField(4);
}

class WatchGroupRequest extends $pb.GeneratedMessage {
  factory WatchGroupRequest() => WatchGroupRequest._();

  WatchGroupRequest._();

  factory WatchGroupRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupRequest()..mergeFromBuffer(data, registry);
  factory WatchGroupRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      WatchGroupRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'WatchGroupRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: WatchGroupRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  WatchGroupRequest copyWith(void Function(WatchGroupRequest) updates) =>
      super.copyWith((message) => updates(message as WatchGroupRequest))
          as WatchGroupRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use WatchGroupRequest() / WatchGroupRequest.new instead')
  static WatchGroupRequest create() => WatchGroupRequest._();
  static $pb.GeneratedMessage $_createMessage() => WatchGroupRequest._();
  @$core.override
  WatchGroupRequest createEmptyInstance() => WatchGroupRequest._();
  @$core.pragma('dart2js:noInline')
  static WatchGroupRequest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<WatchGroupRequest>(
          WatchGroupRequest.$_createMessage);
  static WatchGroupRequest? _defaultInstance;
}

class AddActivityRequest extends $pb.GeneratedMessage {
  factory AddActivityRequest({
    Activity? activity,
    $core.int? amount,
    $core.String? operationId,
    $core.String? day,
  }) {
    final result = AddActivityRequest._();
    if (activity != null) result.activity = activity;
    if (amount != null) result.amount = amount;
    if (operationId != null) result.operationId = operationId;
    if (day != null) result.day = day;
    return result;
  }

  AddActivityRequest._();

  factory AddActivityRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddActivityRequest()..mergeFromBuffer(data, registry);
  factory AddActivityRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AddActivityRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AddActivityRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: AddActivityRequest.$_createMessage)
    ..aE<Activity>(1, _omitFieldNames ? '' : 'activity',
        enumValues: Activity.values)
    ..aI(2, _omitFieldNames ? '' : 'amount', fieldType: $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'operationId')
    ..aOS(4, _omitFieldNames ? '' : 'day')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddActivityRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AddActivityRequest copyWith(void Function(AddActivityRequest) updates) =>
      super.copyWith((message) => updates(message as AddActivityRequest))
          as AddActivityRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AddActivityRequest() / AddActivityRequest.new instead')
  static AddActivityRequest create() => AddActivityRequest._();
  static $pb.GeneratedMessage $_createMessage() => AddActivityRequest._();
  @$core.override
  AddActivityRequest createEmptyInstance() => AddActivityRequest._();
  @$core.pragma('dart2js:noInline')
  static AddActivityRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AddActivityRequest>(
          AddActivityRequest.$_createMessage);
  static AddActivityRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Activity get activity => $_getN(0);
  @$pb.TagNumber(1)
  set activity(Activity value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasActivity() => $_has(0);
  @$pb.TagNumber(1)
  void clearActivity() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get amount => $_getIZ(1);
  @$pb.TagNumber(2)
  set amount($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAmount() => $_has(1);
  @$pb.TagNumber(2)
  void clearAmount() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get operationId => $_getSZ(2);
  @$pb.TagNumber(3)
  set operationId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasOperationId() => $_has(2);
  @$pb.TagNumber(3)
  void clearOperationId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get day => $_getSZ(3);
  @$pb.TagNumber(4)
  set day($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDay() => $_has(3);
  @$pb.TagNumber(4)
  void clearDay() => $_clearField(4);
}

class RotateInviteRequest extends $pb.GeneratedMessage {
  factory RotateInviteRequest() => RotateInviteRequest._();

  RotateInviteRequest._();

  factory RotateInviteRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateInviteRequest()..mergeFromBuffer(data, registry);
  factory RotateInviteRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RotateInviteRequest()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RotateInviteRequest',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: RotateInviteRequest.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateInviteRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RotateInviteRequest copyWith(void Function(RotateInviteRequest) updates) =>
      super.copyWith((message) => updates(message as RotateInviteRequest))
          as RotateInviteRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use RotateInviteRequest() / RotateInviteRequest.new instead')
  static RotateInviteRequest create() => RotateInviteRequest._();
  static $pb.GeneratedMessage $_createMessage() => RotateInviteRequest._();
  @$core.override
  RotateInviteRequest createEmptyInstance() => RotateInviteRequest._();
  @$core.pragma('dart2js:noInline')
  static RotateInviteRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RotateInviteRequest>(
          RotateInviteRequest.$_createMessage);
  static RotateInviteRequest? _defaultInstance;
}

class Invite extends $pb.GeneratedMessage {
  factory Invite({
    $core.String? invite,
  }) {
    final result = Invite._();
    if (invite != null) result.invite = invite;
    return result;
  }

  Invite._();

  factory Invite.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Invite()..mergeFromBuffer(data, registry);
  factory Invite.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Invite()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Invite',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: Invite.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'invite')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Invite clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Invite copyWith(void Function(Invite) updates) =>
      super.copyWith((message) => updates(message as Invite)) as Invite;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Invite() / Invite.new instead')
  static Invite create() => Invite._();
  static $pb.GeneratedMessage $_createMessage() => Invite._();
  @$core.override
  Invite createEmptyInstance() => Invite._();
  @$core.pragma('dart2js:noInline')
  static Invite getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Invite>(Invite.$_createMessage);
  static Invite? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get invite => $_getSZ(0);
  @$pb.TagNumber(1)
  set invite($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInvite() => $_has(0);
  @$pb.TagNumber(1)
  void clearInvite() => $_clearField(1);
}

class Standing extends $pb.GeneratedMessage {
  factory Standing({
    $core.String? memberId,
    $core.String? nickname,
    $core.int? squats,
    $core.int? pushups,
    $core.int? steps,
  }) {
    final result = Standing._();
    if (memberId != null) result.memberId = memberId;
    if (nickname != null) result.nickname = nickname;
    if (squats != null) result.squats = squats;
    if (pushups != null) result.pushups = pushups;
    if (steps != null) result.steps = steps;
    return result;
  }

  Standing._();

  factory Standing.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Standing()..mergeFromBuffer(data, registry);
  factory Standing.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Standing()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Standing',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: Standing.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'memberId')
    ..aOS(2, _omitFieldNames ? '' : 'nickname')
    ..aI(3, _omitFieldNames ? '' : 'squats', fieldType: $pb.PbFieldType.OU3)
    ..aI(4, _omitFieldNames ? '' : 'pushups', fieldType: $pb.PbFieldType.OU3)
    ..aI(5, _omitFieldNames ? '' : 'steps', fieldType: $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Standing clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Standing copyWith(void Function(Standing) updates) =>
      super.copyWith((message) => updates(message as Standing)) as Standing;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Standing() / Standing.new instead')
  static Standing create() => Standing._();
  static $pb.GeneratedMessage $_createMessage() => Standing._();
  @$core.override
  Standing createEmptyInstance() => Standing._();
  @$core.pragma('dart2js:noInline')
  static Standing getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Standing>(Standing.$_createMessage);
  static Standing? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get memberId => $_getSZ(0);
  @$pb.TagNumber(1)
  set memberId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMemberId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMemberId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get nickname => $_getSZ(1);
  @$pb.TagNumber(2)
  set nickname($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasNickname() => $_has(1);
  @$pb.TagNumber(2)
  void clearNickname() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get squats => $_getIZ(2);
  @$pb.TagNumber(3)
  set squats($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSquats() => $_has(2);
  @$pb.TagNumber(3)
  void clearSquats() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get pushups => $_getIZ(3);
  @$pb.TagNumber(4)
  set pushups($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPushups() => $_has(3);
  @$pb.TagNumber(4)
  void clearPushups() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get steps => $_getIZ(4);
  @$pb.TagNumber(5)
  set steps($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSteps() => $_has(4);
  @$pb.TagNumber(5)
  void clearSteps() => $_clearField(5);
}

class GroupSnapshot extends $pb.GeneratedMessage {
  factory GroupSnapshot({
    $core.String? groupId,
    $core.String? name,
    $core.String? timezone,
    $core.String? day,
    $core.String? ownerId,
    $core.Iterable<Standing>? standings,
  }) {
    final result = GroupSnapshot._();
    if (groupId != null) result.groupId = groupId;
    if (name != null) result.name = name;
    if (timezone != null) result.timezone = timezone;
    if (day != null) result.day = day;
    if (ownerId != null) result.ownerId = ownerId;
    if (standings != null) result.standings.addAll(standings);
    return result;
  }

  GroupSnapshot._();

  factory GroupSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupSnapshot()..mergeFromBuffer(data, registry);
  factory GroupSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GroupSnapshot()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GroupSnapshot',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'activity.v1'),
      createEmptyInstance: GroupSnapshot.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'groupId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'timezone')
    ..aOS(4, _omitFieldNames ? '' : 'day')
    ..aOS(5, _omitFieldNames ? '' : 'ownerId')
    ..pPM<Standing>(6, _omitFieldNames ? '' : 'standings',
        subBuilder: Standing.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupSnapshot clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GroupSnapshot copyWith(void Function(GroupSnapshot) updates) =>
      super.copyWith((message) => updates(message as GroupSnapshot))
          as GroupSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GroupSnapshot() / GroupSnapshot.new instead')
  static GroupSnapshot create() => GroupSnapshot._();
  static $pb.GeneratedMessage $_createMessage() => GroupSnapshot._();
  @$core.override
  GroupSnapshot createEmptyInstance() => GroupSnapshot._();
  @$core.pragma('dart2js:noInline')
  static GroupSnapshot getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GroupSnapshot>(
          GroupSnapshot.$_createMessage);
  static GroupSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get groupId => $_getSZ(0);
  @$pb.TagNumber(1)
  set groupId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGroupId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGroupId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get timezone => $_getSZ(2);
  @$pb.TagNumber(3)
  set timezone($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTimezone() => $_has(2);
  @$pb.TagNumber(3)
  void clearTimezone() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get day => $_getSZ(3);
  @$pb.TagNumber(4)
  set day($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDay() => $_has(3);
  @$pb.TagNumber(4)
  void clearDay() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get ownerId => $_getSZ(4);
  @$pb.TagNumber(5)
  set ownerId($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOwnerId() => $_has(4);
  @$pb.TagNumber(5)
  void clearOwnerId() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<Standing> get standings => $_getList(5);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
