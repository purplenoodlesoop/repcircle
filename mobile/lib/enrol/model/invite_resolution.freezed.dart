// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'invite_resolution.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$InviteResolution {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteResolution);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InviteResolution()';
}


}

/// @nodoc
class $InviteResolutionCopyWith<$Res>  {
$InviteResolutionCopyWith(InviteResolution _, $Res Function(InviteResolution) __);
}


/// Adds pattern-matching-related methods to [InviteResolution].
extension InviteResolutionPatterns on InviteResolution {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( InviteNone value)?  none,TResult Function( InviteChecking value)?  checking,TResult Function( InviteRetrying value)?  retrying,TResult Function( InviteJoinable value)?  joinable,TResult Function( InviteHeld value)?  held,TResult Function( InviteUnknown value)?  unknown,TResult Function( InviteFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case InviteNone() when none != null:
return none(_that);case InviteChecking() when checking != null:
return checking(_that);case InviteRetrying() when retrying != null:
return retrying(_that);case InviteJoinable() when joinable != null:
return joinable(_that);case InviteHeld() when held != null:
return held(_that);case InviteUnknown() when unknown != null:
return unknown(_that);case InviteFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( InviteNone value)  none,required TResult Function( InviteChecking value)  checking,required TResult Function( InviteRetrying value)  retrying,required TResult Function( InviteJoinable value)  joinable,required TResult Function( InviteHeld value)  held,required TResult Function( InviteUnknown value)  unknown,required TResult Function( InviteFailed value)  failed,}){
final _that = this;
switch (_that) {
case InviteNone():
return none(_that);case InviteChecking():
return checking(_that);case InviteRetrying():
return retrying(_that);case InviteJoinable():
return joinable(_that);case InviteHeld():
return held(_that);case InviteUnknown():
return unknown(_that);case InviteFailed():
return failed(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( InviteNone value)?  none,TResult? Function( InviteChecking value)?  checking,TResult? Function( InviteRetrying value)?  retrying,TResult? Function( InviteJoinable value)?  joinable,TResult? Function( InviteHeld value)?  held,TResult? Function( InviteUnknown value)?  unknown,TResult? Function( InviteFailed value)?  failed,}){
final _that = this;
switch (_that) {
case InviteNone() when none != null:
return none(_that);case InviteChecking() when checking != null:
return checking(_that);case InviteRetrying() when retrying != null:
return retrying(_that);case InviteJoinable() when joinable != null:
return joinable(_that);case InviteHeld() when held != null:
return held(_that);case InviteUnknown() when unknown != null:
return unknown(_that);case InviteFailed() when failed != null:
return failed(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  none,TResult Function( String code)?  checking,TResult Function( String code,  Failure failure)?  retrying,TResult Function( String code)?  joinable,TResult Function( String groupId)?  held,TResult Function( String code)?  unknown,TResult Function( String code,  Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case InviteNone() when none != null:
return none();case InviteChecking() when checking != null:
return checking(_that.code);case InviteRetrying() when retrying != null:
return retrying(_that.code,_that.failure);case InviteJoinable() when joinable != null:
return joinable(_that.code);case InviteHeld() when held != null:
return held(_that.groupId);case InviteUnknown() when unknown != null:
return unknown(_that.code);case InviteFailed() when failed != null:
return failed(_that.code,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  none,required TResult Function( String code)  checking,required TResult Function( String code,  Failure failure)  retrying,required TResult Function( String code)  joinable,required TResult Function( String groupId)  held,required TResult Function( String code)  unknown,required TResult Function( String code,  Failure failure)  failed,}) {final _that = this;
switch (_that) {
case InviteNone():
return none();case InviteChecking():
return checking(_that.code);case InviteRetrying():
return retrying(_that.code,_that.failure);case InviteJoinable():
return joinable(_that.code);case InviteHeld():
return held(_that.groupId);case InviteUnknown():
return unknown(_that.code);case InviteFailed():
return failed(_that.code,_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  none,TResult? Function( String code)?  checking,TResult? Function( String code,  Failure failure)?  retrying,TResult? Function( String code)?  joinable,TResult? Function( String groupId)?  held,TResult? Function( String code)?  unknown,TResult? Function( String code,  Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case InviteNone() when none != null:
return none();case InviteChecking() when checking != null:
return checking(_that.code);case InviteRetrying() when retrying != null:
return retrying(_that.code,_that.failure);case InviteJoinable() when joinable != null:
return joinable(_that.code);case InviteHeld() when held != null:
return held(_that.groupId);case InviteUnknown() when unknown != null:
return unknown(_that.code);case InviteFailed() when failed != null:
return failed(_that.code,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class InviteNone implements InviteResolution {
  const InviteNone();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteNone);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'InviteResolution.none()';
}


}




/// @nodoc


class InviteChecking implements InviteResolution {
  const InviteChecking(this.code);
  

 final  String code;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteCheckingCopyWith<InviteChecking> get copyWith => _$InviteCheckingCopyWithImpl<InviteChecking>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteChecking&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'InviteResolution.checking(code: $code)';
}


}

/// @nodoc
abstract mixin class $InviteCheckingCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteCheckingCopyWith(InviteChecking value, $Res Function(InviteChecking) _then) = _$InviteCheckingCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$InviteCheckingCopyWithImpl<$Res>
    implements $InviteCheckingCopyWith<$Res> {
  _$InviteCheckingCopyWithImpl(this._self, this._then);

  final InviteChecking _self;
  final $Res Function(InviteChecking) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(InviteChecking(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class InviteRetrying implements InviteResolution {
  const InviteRetrying(this.code, this.failure);
  

 final  String code;
 final  Failure failure;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteRetryingCopyWith<InviteRetrying> get copyWith => _$InviteRetryingCopyWithImpl<InviteRetrying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteRetrying&&(identical(other.code, code) || other.code == code)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,failure);
}

@override
String toString() {
    return 'InviteResolution.retrying(code: $code, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $InviteRetryingCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteRetryingCopyWith(InviteRetrying value, $Res Function(InviteRetrying) _then) = _$InviteRetryingCopyWithImpl;
@useResult
$Res call({
 String code, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$InviteRetryingCopyWithImpl<$Res>
    implements $InviteRetryingCopyWith<$Res> {
  _$InviteRetryingCopyWithImpl(this._self, this._then);

  final InviteRetrying _self;
  final $Res Function(InviteRetrying) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? failure = null,}) {
  return _then(InviteRetrying(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of InviteResolution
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


class InviteJoinable implements InviteResolution {
  const InviteJoinable(this.code);
  

 final  String code;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteJoinableCopyWith<InviteJoinable> get copyWith => _$InviteJoinableCopyWithImpl<InviteJoinable>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteJoinable&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'InviteResolution.joinable(code: $code)';
}


}

/// @nodoc
abstract mixin class $InviteJoinableCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteJoinableCopyWith(InviteJoinable value, $Res Function(InviteJoinable) _then) = _$InviteJoinableCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$InviteJoinableCopyWithImpl<$Res>
    implements $InviteJoinableCopyWith<$Res> {
  _$InviteJoinableCopyWithImpl(this._self, this._then);

  final InviteJoinable _self;
  final $Res Function(InviteJoinable) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(InviteJoinable(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class InviteHeld implements InviteResolution {
  const InviteHeld(this.groupId);
  

 final  String groupId;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteHeldCopyWith<InviteHeld> get copyWith => _$InviteHeldCopyWithImpl<InviteHeld>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteHeld&&(identical(other.groupId, groupId) || other.groupId == groupId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,groupId);
}

@override
String toString() {
    return 'InviteResolution.held(groupId: $groupId)';
}


}

/// @nodoc
abstract mixin class $InviteHeldCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteHeldCopyWith(InviteHeld value, $Res Function(InviteHeld) _then) = _$InviteHeldCopyWithImpl;
@useResult
$Res call({
 String groupId
});




}
/// @nodoc
class _$InviteHeldCopyWithImpl<$Res>
    implements $InviteHeldCopyWith<$Res> {
  _$InviteHeldCopyWithImpl(this._self, this._then);

  final InviteHeld _self;
  final $Res Function(InviteHeld) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? groupId = null,}) {
  return _then(InviteHeld(
null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class InviteUnknown implements InviteResolution {
  const InviteUnknown(this.code);
  

 final  String code;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteUnknownCopyWith<InviteUnknown> get copyWith => _$InviteUnknownCopyWithImpl<InviteUnknown>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteUnknown&&(identical(other.code, code) || other.code == code));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code);
}

@override
String toString() {
    return 'InviteResolution.unknown(code: $code)';
}


}

/// @nodoc
abstract mixin class $InviteUnknownCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteUnknownCopyWith(InviteUnknown value, $Res Function(InviteUnknown) _then) = _$InviteUnknownCopyWithImpl;
@useResult
$Res call({
 String code
});




}
/// @nodoc
class _$InviteUnknownCopyWithImpl<$Res>
    implements $InviteUnknownCopyWith<$Res> {
  _$InviteUnknownCopyWithImpl(this._self, this._then);

  final InviteUnknown _self;
  final $Res Function(InviteUnknown) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,}) {
  return _then(InviteUnknown(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class InviteFailed implements InviteResolution {
  const InviteFailed(this.code, this.failure);
  

 final  String code;
 final  Failure failure;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InviteFailedCopyWith<InviteFailed> get copyWith => _$InviteFailedCopyWithImpl<InviteFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is InviteFailed&&(identical(other.code, code) || other.code == code)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,failure);
}

@override
String toString() {
    return 'InviteResolution.failed(code: $code, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $InviteFailedCopyWith<$Res> implements $InviteResolutionCopyWith<$Res> {
  factory $InviteFailedCopyWith(InviteFailed value, $Res Function(InviteFailed) _then) = _$InviteFailedCopyWithImpl;
@useResult
$Res call({
 String code, Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$InviteFailedCopyWithImpl<$Res>
    implements $InviteFailedCopyWith<$Res> {
  _$InviteFailedCopyWithImpl(this._self, this._then);

  final InviteFailed _self;
  final $Res Function(InviteFailed) _then;

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? failure = null,}) {
  return _then(InviteFailed(
null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of InviteResolution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res> get failure {
  
  return $FailureCopyWith<$Res>(_self.failure, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

// dart format on
