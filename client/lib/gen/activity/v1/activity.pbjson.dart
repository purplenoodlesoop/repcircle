// This is a generated file - do not edit.
//
// Generated from activity/v1/activity.proto.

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

@$core.Deprecated('Use activityDescriptor instead')
const Activity$json = {
  '1': 'Activity',
  '2': [
    {'1': 'ACTIVITY_UNSPECIFIED', '2': 0},
    {'1': 'ACTIVITY_SQUATS', '2': 1},
    {'1': 'ACTIVITY_PUSHUPS', '2': 2},
    {'1': 'ACTIVITY_STEPS', '2': 3},
  ],
};

/// Descriptor for `Activity`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List activityDescriptor = $convert.base64Decode(
    'CghBY3Rpdml0eRIYChRBQ1RJVklUWV9VTlNQRUNJRklFRBAAEhMKD0FDVElWSVRZX1NRVUFUUx'
    'ABEhQKEEFDVElWSVRZX1BVU0hVUFMQAhISCg5BQ1RJVklUWV9TVEVQUxAD');

@$core.Deprecated('Use createGroupRequestDescriptor instead')
const CreateGroupRequest$json = {
  '1': 'CreateGroupRequest',
  '2': [
    {'1': 'group_name', '3': 1, '4': 1, '5': 9, '10': 'groupName'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {'1': 'timezone', '3': 3, '4': 1, '5': 9, '10': 'timezone'},
  ],
};

/// Descriptor for `CreateGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createGroupRequestDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVHcm91cFJlcXVlc3QSHQoKZ3JvdXBfbmFtZRgBIAEoCVIJZ3JvdXBOYW1lEhoKCG'
    '5pY2tuYW1lGAIgASgJUghuaWNrbmFtZRIaCgh0aW1lem9uZRgDIAEoCVIIdGltZXpvbmU=');

@$core.Deprecated('Use joinGroupRequestDescriptor instead')
const JoinGroupRequest$json = {
  '1': 'JoinGroupRequest',
  '2': [
    {'1': 'invite', '3': 1, '4': 1, '5': 9, '10': 'invite'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
  ],
};

/// Descriptor for `JoinGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List joinGroupRequestDescriptor = $convert.base64Decode(
    'ChBKb2luR3JvdXBSZXF1ZXN0EhYKBmludml0ZRgBIAEoCVIGaW52aXRlEhoKCG5pY2tuYW1lGA'
    'IgASgJUghuaWNrbmFtZQ==');

@$core.Deprecated('Use membershipDescriptor instead')
const Membership$json = {
  '1': 'Membership',
  '2': [
    {'1': 'group_id', '3': 1, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'member_id', '3': 2, '4': 1, '5': 9, '10': 'memberId'},
    {'1': 'token', '3': 3, '4': 1, '5': 9, '10': 'token'},
    {'1': 'invite', '3': 4, '4': 1, '5': 9, '10': 'invite'},
  ],
};

/// Descriptor for `Membership`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List membershipDescriptor = $convert.base64Decode(
    'CgpNZW1iZXJzaGlwEhkKCGdyb3VwX2lkGAEgASgJUgdncm91cElkEhsKCW1lbWJlcl9pZBgCIA'
    'EoCVIIbWVtYmVySWQSFAoFdG9rZW4YAyABKAlSBXRva2VuEhYKBmludml0ZRgEIAEoCVIGaW52'
    'aXRl');

@$core.Deprecated('Use watchGroupRequestDescriptor instead')
const WatchGroupRequest$json = {
  '1': 'WatchGroupRequest',
};

/// Descriptor for `WatchGroupRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List watchGroupRequestDescriptor =
    $convert.base64Decode('ChFXYXRjaEdyb3VwUmVxdWVzdA==');

@$core.Deprecated('Use addActivityRequestDescriptor instead')
const AddActivityRequest$json = {
  '1': 'AddActivityRequest',
  '2': [
    {
      '1': 'activity',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.activity.v1.Activity',
      '10': 'activity'
    },
    {'1': 'amount', '3': 2, '4': 1, '5': 13, '10': 'amount'},
    {'1': 'operation_id', '3': 3, '4': 1, '5': 9, '10': 'operationId'},
    {'1': 'day', '3': 4, '4': 1, '5': 9, '10': 'day'},
  ],
};

/// Descriptor for `AddActivityRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List addActivityRequestDescriptor = $convert.base64Decode(
    'ChJBZGRBY3Rpdml0eVJlcXVlc3QSMQoIYWN0aXZpdHkYASABKA4yFS5hY3Rpdml0eS52MS5BY3'
    'Rpdml0eVIIYWN0aXZpdHkSFgoGYW1vdW50GAIgASgNUgZhbW91bnQSIQoMb3BlcmF0aW9uX2lk'
    'GAMgASgJUgtvcGVyYXRpb25JZBIQCgNkYXkYBCABKAlSA2RheQ==');

@$core.Deprecated('Use rotateInviteRequestDescriptor instead')
const RotateInviteRequest$json = {
  '1': 'RotateInviteRequest',
};

/// Descriptor for `RotateInviteRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List rotateInviteRequestDescriptor =
    $convert.base64Decode('ChNSb3RhdGVJbnZpdGVSZXF1ZXN0');

@$core.Deprecated('Use inviteDescriptor instead')
const Invite$json = {
  '1': 'Invite',
  '2': [
    {'1': 'invite', '3': 1, '4': 1, '5': 9, '10': 'invite'},
  ],
};

/// Descriptor for `Invite`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List inviteDescriptor =
    $convert.base64Decode('CgZJbnZpdGUSFgoGaW52aXRlGAEgASgJUgZpbnZpdGU=');

@$core.Deprecated('Use standingDescriptor instead')
const Standing$json = {
  '1': 'Standing',
  '2': [
    {'1': 'member_id', '3': 1, '4': 1, '5': 9, '10': 'memberId'},
    {'1': 'nickname', '3': 2, '4': 1, '5': 9, '10': 'nickname'},
    {'1': 'squats', '3': 3, '4': 1, '5': 13, '10': 'squats'},
    {'1': 'pushups', '3': 4, '4': 1, '5': 13, '10': 'pushups'},
    {'1': 'steps', '3': 5, '4': 1, '5': 13, '10': 'steps'},
  ],
};

/// Descriptor for `Standing`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List standingDescriptor = $convert.base64Decode(
    'CghTdGFuZGluZxIbCgltZW1iZXJfaWQYASABKAlSCG1lbWJlcklkEhoKCG5pY2tuYW1lGAIgAS'
    'gJUghuaWNrbmFtZRIWCgZzcXVhdHMYAyABKA1SBnNxdWF0cxIYCgdwdXNodXBzGAQgASgNUgdw'
    'dXNodXBzEhQKBXN0ZXBzGAUgASgNUgVzdGVwcw==');

@$core.Deprecated('Use groupSnapshotDescriptor instead')
const GroupSnapshot$json = {
  '1': 'GroupSnapshot',
  '2': [
    {'1': 'group_id', '3': 1, '4': 1, '5': 9, '10': 'groupId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'timezone', '3': 3, '4': 1, '5': 9, '10': 'timezone'},
    {'1': 'day', '3': 4, '4': 1, '5': 9, '10': 'day'},
    {'1': 'owner_id', '3': 5, '4': 1, '5': 9, '10': 'ownerId'},
    {
      '1': 'standings',
      '3': 6,
      '4': 3,
      '5': 11,
      '6': '.activity.v1.Standing',
      '10': 'standings'
    },
  ],
};

/// Descriptor for `GroupSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List groupSnapshotDescriptor = $convert.base64Decode(
    'Cg1Hcm91cFNuYXBzaG90EhkKCGdyb3VwX2lkGAEgASgJUgdncm91cElkEhIKBG5hbWUYAiABKA'
    'lSBG5hbWUSGgoIdGltZXpvbmUYAyABKAlSCHRpbWV6b25lEhAKA2RheRgEIAEoCVIDZGF5EhkK'
    'CG93bmVyX2lkGAUgASgJUgdvd25lcklkEjMKCXN0YW5kaW5ncxgGIAMoCzIVLmFjdGl2aXR5Ln'
    'YxLlN0YW5kaW5nUglzdGFuZGluZ3M=');
