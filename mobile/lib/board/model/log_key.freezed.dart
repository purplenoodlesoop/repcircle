// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'log_key.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LogKey {

 String get day; Activity get activity; int get seq;
/// Create a copy of LogKey
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogKeyCopyWith<LogKey> get copyWith => _$LogKeyCopyWithImpl<LogKey>(this as LogKey, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as LogKey;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LogKey&&(identical(other.day, _this.day) || other.day == _this.day)&&(identical(other.activity, _this.activity) || other.activity == _this.activity)&&(identical(other.seq, _this.seq) || other.seq == _this.seq));
}


@override
int get hashCode {
  final _this = this as LogKey;
  return Object.hash(runtimeType,_this.day,_this.activity,_this.seq);
}

@override
String toString() {
  final _this = this as LogKey;
  return 'LogKey(day: ${_this.day}, activity: ${_this.activity}, seq: ${_this.seq})';
}


}

/// @nodoc
abstract mixin class $LogKeyCopyWith<$Res>  {
  factory $LogKeyCopyWith(LogKey value, $Res Function(LogKey) _then) = _$LogKeyCopyWithImpl;
@useResult
$Res call({
 String day, Activity activity, int seq
});




}
/// @nodoc
class _$LogKeyCopyWithImpl<$Res>
    implements $LogKeyCopyWith<$Res> {
  _$LogKeyCopyWithImpl(this._self, this._then);

  final LogKey _self;
  final $Res Function(LogKey) _then;

/// Create a copy of LogKey
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? day = null,Object? activity = null,Object? seq = null,}) {
  return _then(LogKey(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as Activity,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [LogKey].
extension LogKeyPatterns on LogKey {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LogKey value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LogKey() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LogKey value)  $default,){
final _that = this;
switch (_that) {
case _LogKey():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LogKey value)?  $default,){
final _that = this;
switch (_that) {
case _LogKey() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String day,  Activity activity,  int seq)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LogKey() when $default != null:
return $default(_that.day,_that.activity,_that.seq);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String day,  Activity activity,  int seq)  $default,) {final _that = this;
switch (_that) {
case _LogKey():
return $default(_that.day,_that.activity,_that.seq);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String day,  Activity activity,  int seq)?  $default,) {final _that = this;
switch (_that) {
case _LogKey() when $default != null:
return $default(_that.day,_that.activity,_that.seq);case _:
  return null;

}
}

}

/// @nodoc


class _LogKey extends LogKey {
  const _LogKey({required this.day, required this.activity, required this.seq}): super._();
  

@override final  String day;
@override final  Activity activity;
@override final  int seq;

/// Create a copy of LogKey
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogKeyCopyWith<_LogKey> get copyWith => __$LogKeyCopyWithImpl<_LogKey>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LogKey&&(identical(other.day, day) || other.day == day)&&(identical(other.activity, activity) || other.activity == activity)&&(identical(other.seq, seq) || other.seq == seq));
}


@override
int get hashCode {
    return Object.hash(runtimeType,day,activity,seq);
}

@override
String toString() {
    return 'LogKey(day: $day, activity: $activity, seq: $seq)';
}


}

/// @nodoc
abstract mixin class _$LogKeyCopyWith<$Res> implements $LogKeyCopyWith<$Res> {
  factory _$LogKeyCopyWith(_LogKey value, $Res Function(_LogKey) _then) = __$LogKeyCopyWithImpl;
@override @useResult
$Res call({
 String day, Activity activity, int seq
});




}
/// @nodoc
class __$LogKeyCopyWithImpl<$Res>
    implements _$LogKeyCopyWith<$Res> {
  __$LogKeyCopyWithImpl(this._self, this._then);

  final _LogKey _self;
  final $Res Function(_LogKey) _then;

/// Create a copy of LogKey
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? day = null,Object? activity = null,Object? seq = null,}) {
  return _then(_LogKey(
day: null == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as String,activity: null == activity ? _self.activity : activity // ignore: cast_nullable_to_non_nullable
as Activity,seq: null == seq ? _self.seq : seq // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
