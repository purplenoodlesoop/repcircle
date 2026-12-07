// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrol_status.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$EnrolStatus {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolStatus);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EnrolStatus()';
}


}

/// @nodoc
class $EnrolStatusCopyWith<$Res>  {
$EnrolStatusCopyWith(EnrolStatus _, $Res Function(EnrolStatus) __);
}


/// Adds pattern-matching-related methods to [EnrolStatus].
extension EnrolStatusPatterns on EnrolStatus {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( EnrolIdle value)?  idle,TResult Function( EnrolSending value)?  sending,TResult Function( EnrolRetrying value)?  retrying,TResult Function( EnrolFailed value)?  failed,TResult Function( Enrolled value)?  enrolled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case EnrolIdle() when idle != null:
return idle(_that);case EnrolSending() when sending != null:
return sending(_that);case EnrolRetrying() when retrying != null:
return retrying(_that);case EnrolFailed() when failed != null:
return failed(_that);case Enrolled() when enrolled != null:
return enrolled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( EnrolIdle value)  idle,required TResult Function( EnrolSending value)  sending,required TResult Function( EnrolRetrying value)  retrying,required TResult Function( EnrolFailed value)  failed,required TResult Function( Enrolled value)  enrolled,}){
final _that = this;
switch (_that) {
case EnrolIdle():
return idle(_that);case EnrolSending():
return sending(_that);case EnrolRetrying():
return retrying(_that);case EnrolFailed():
return failed(_that);case Enrolled():
return enrolled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( EnrolIdle value)?  idle,TResult? Function( EnrolSending value)?  sending,TResult? Function( EnrolRetrying value)?  retrying,TResult? Function( EnrolFailed value)?  failed,TResult? Function( Enrolled value)?  enrolled,}){
final _that = this;
switch (_that) {
case EnrolIdle() when idle != null:
return idle(_that);case EnrolSending() when sending != null:
return sending(_that);case EnrolRetrying() when retrying != null:
return retrying(_that);case EnrolFailed() when failed != null:
return failed(_that);case Enrolled() when enrolled != null:
return enrolled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  sending,TResult Function( Failure failure)?  retrying,TResult Function( Failure failure)?  failed,TResult Function( String groupId)?  enrolled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case EnrolIdle() when idle != null:
return idle();case EnrolSending() when sending != null:
return sending();case EnrolRetrying() when retrying != null:
return retrying(_that.failure);case EnrolFailed() when failed != null:
return failed(_that.failure);case Enrolled() when enrolled != null:
return enrolled(_that.groupId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  sending,required TResult Function( Failure failure)  retrying,required TResult Function( Failure failure)  failed,required TResult Function( String groupId)  enrolled,}) {final _that = this;
switch (_that) {
case EnrolIdle():
return idle();case EnrolSending():
return sending();case EnrolRetrying():
return retrying(_that.failure);case EnrolFailed():
return failed(_that.failure);case Enrolled():
return enrolled(_that.groupId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  sending,TResult? Function( Failure failure)?  retrying,TResult? Function( Failure failure)?  failed,TResult? Function( String groupId)?  enrolled,}) {final _that = this;
switch (_that) {
case EnrolIdle() when idle != null:
return idle();case EnrolSending() when sending != null:
return sending();case EnrolRetrying() when retrying != null:
return retrying(_that.failure);case EnrolFailed() when failed != null:
return failed(_that.failure);case Enrolled() when enrolled != null:
return enrolled(_that.groupId);case _:
  return null;

}
}

}

/// @nodoc


class EnrolIdle implements EnrolStatus {
  const EnrolIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EnrolStatus.idle()';
}


}




/// @nodoc


class EnrolSending implements EnrolStatus {
  const EnrolSending();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolSending);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'EnrolStatus.sending()';
}


}




/// @nodoc


class EnrolRetrying implements EnrolStatus {
  const EnrolRetrying(this.failure);
  

 final  Failure failure;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolRetryingCopyWith<EnrolRetrying> get copyWith => _$EnrolRetryingCopyWithImpl<EnrolRetrying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolRetrying&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'EnrolStatus.retrying(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $EnrolRetryingCopyWith<$Res> implements $EnrolStatusCopyWith<$Res> {
  factory $EnrolRetryingCopyWith(EnrolRetrying value, $Res Function(EnrolRetrying) _then) = _$EnrolRetryingCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$EnrolRetryingCopyWithImpl<$Res>
    implements $EnrolRetryingCopyWith<$Res> {
  _$EnrolRetryingCopyWithImpl(this._self, this._then);

  final EnrolRetrying _self;
  final $Res Function(EnrolRetrying) _then;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(EnrolRetrying(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class EnrolFailed implements EnrolStatus {
  const EnrolFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolFailedCopyWith<EnrolFailed> get copyWith => _$EnrolFailedCopyWithImpl<EnrolFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'EnrolStatus.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $EnrolFailedCopyWith<$Res> implements $EnrolStatusCopyWith<$Res> {
  factory $EnrolFailedCopyWith(EnrolFailed value, $Res Function(EnrolFailed) _then) = _$EnrolFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$EnrolFailedCopyWithImpl<$Res>
    implements $EnrolFailedCopyWith<$Res> {
  _$EnrolFailedCopyWithImpl(this._self, this._then);

  final EnrolFailed _self;
  final $Res Function(EnrolFailed) _then;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(EnrolFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc


class Enrolled implements EnrolStatus {
  const Enrolled(this.groupId);
  

 final  String groupId;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolledCopyWith<Enrolled> get copyWith => _$EnrolledCopyWithImpl<Enrolled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Enrolled&&(identical(other.groupId, groupId) || other.groupId == groupId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,groupId);
}

@override
String toString() {
    return 'EnrolStatus.enrolled(groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class $EnrolledCopyWith<$Res> implements $EnrolStatusCopyWith<$Res> {
  factory $EnrolledCopyWith(Enrolled value, $Res Function(Enrolled) _then) = _$EnrolledCopyWithImpl;
@useResult
$Res call({
 String groupId
});




}
/// @nodoc
class _$EnrolledCopyWithImpl<$Res>
    implements $EnrolledCopyWith<$Res> {
  _$EnrolledCopyWithImpl(this._self, this._then);

  final Enrolled _self;
  final $Res Function(Enrolled) _then;

/// Create a copy of EnrolStatus
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,}) {
  return _then(Enrolled(
null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
