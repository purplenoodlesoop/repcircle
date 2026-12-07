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

class Activity extends $pb.ProtobufEnum {
  static const Activity ACTIVITY_UNSPECIFIED =
      Activity._(0, _omitEnumNames ? '' : 'ACTIVITY_UNSPECIFIED');
  static const Activity ACTIVITY_SQUATS =
      Activity._(1, _omitEnumNames ? '' : 'ACTIVITY_SQUATS');
  static const Activity ACTIVITY_PUSHUPS =
      Activity._(2, _omitEnumNames ? '' : 'ACTIVITY_PUSHUPS');
  static const Activity ACTIVITY_STEPS =
      Activity._(3, _omitEnumNames ? '' : 'ACTIVITY_STEPS');

  static const $core.List<Activity> values = <Activity>[
    ACTIVITY_UNSPECIFIED,
    ACTIVITY_SQUATS,
    ACTIVITY_PUSHUPS,
    ACTIVITY_STEPS,
  ];

  static final $core.List<Activity?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Activity? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Activity._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
