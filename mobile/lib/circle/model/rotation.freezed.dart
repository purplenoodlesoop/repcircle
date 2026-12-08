// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rotation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Rotation {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Rotation);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Rotation()';
}


}

/// @nodoc
class $RotationCopyWith<$Res>  {
$RotationCopyWith(Rotation _, $Res Function(Rotation) __);
}


/// Adds pattern-matching-related methods to [Rotation].
extension RotationPatterns on Rotation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( RotationIdle value)?  idle,TResult Function( Rotating value)?  rotating,TResult Function( RotationRetrying value)?  retrying,TResult Function( RotationFailed value)?  failed,required TResult orElse(),}){
final _that = this;
switch (_that) {
case RotationIdle() when idle != null:
return idle(_that);case Rotating() when rotating != null:
return rotating(_that);case RotationRetrying() when retrying != null:
return retrying(_that);case RotationFailed() when failed != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( RotationIdle value)  idle,required TResult Function( Rotating value)  rotating,required TResult Function( RotationRetrying value)  retrying,required TResult Function( RotationFailed value)  failed,}){
final _that = this;
switch (_that) {
case RotationIdle():
return idle(_that);case Rotating():
return rotating(_that);case RotationRetrying():
return retrying(_that);case RotationFailed():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( RotationIdle value)?  idle,TResult? Function( Rotating value)?  rotating,TResult? Function( RotationRetrying value)?  retrying,TResult? Function( RotationFailed value)?  failed,}){
final _that = this;
switch (_that) {
case RotationIdle() when idle != null:
return idle(_that);case Rotating() when rotating != null:
return rotating(_that);case RotationRetrying() when retrying != null:
return retrying(_that);case RotationFailed() when failed != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function()?  rotating,TResult Function( Failure failure)?  retrying,TResult Function( Failure failure)?  failed,required TResult orElse(),}) {final _that = this;
switch (_that) {
case RotationIdle() when idle != null:
return idle();case Rotating() when rotating != null:
return rotating();case RotationRetrying() when retrying != null:
return retrying(_that.failure);case RotationFailed() when failed != null:
return failed(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function()  rotating,required TResult Function( Failure failure)  retrying,required TResult Function( Failure failure)  failed,}) {final _that = this;
switch (_that) {
case RotationIdle():
return idle();case Rotating():
return rotating();case RotationRetrying():
return retrying(_that.failure);case RotationFailed():
return failed(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function()?  rotating,TResult? Function( Failure failure)?  retrying,TResult? Function( Failure failure)?  failed,}) {final _that = this;
switch (_that) {
case RotationIdle() when idle != null:
return idle();case Rotating() when rotating != null:
return rotating();case RotationRetrying() when retrying != null:
return retrying(_that.failure);case RotationFailed() when failed != null:
return failed(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class RotationIdle implements Rotation {
  const RotationIdle();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RotationIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Rotation.idle()';
}


}




/// @nodoc


class Rotating implements Rotation {
  const Rotating();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Rotating);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Rotation.rotating()';
}


}




/// @nodoc


class RotationRetrying implements Rotation {
  const RotationRetrying(this.failure);
  

 final  Failure failure;

/// Create a copy of Rotation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RotationRetryingCopyWith<RotationRetrying> get copyWith => _$RotationRetryingCopyWithImpl<RotationRetrying>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RotationRetrying&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'Rotation.retrying(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RotationRetryingCopyWith<$Res> implements $RotationCopyWith<$Res> {
  factory $RotationRetryingCopyWith(RotationRetrying value, $Res Function(RotationRetrying) _then) = _$RotationRetryingCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$RotationRetryingCopyWithImpl<$Res>
    implements $RotationRetryingCopyWith<$Res> {
  _$RotationRetryingCopyWithImpl(this._self, this._then);

  final RotationRetrying _self;
  final $Res Function(RotationRetrying) _then;

/// Create a copy of Rotation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(RotationRetrying(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of Rotation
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


class RotationFailed implements Rotation {
  const RotationFailed(this.failure);
  

 final  Failure failure;

/// Create a copy of Rotation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RotationFailedCopyWith<RotationFailed> get copyWith => _$RotationFailedCopyWithImpl<RotationFailed>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RotationFailed&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'Rotation.failed(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $RotationFailedCopyWith<$Res> implements $RotationCopyWith<$Res> {
  factory $RotationFailedCopyWith(RotationFailed value, $Res Function(RotationFailed) _then) = _$RotationFailedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$RotationFailedCopyWithImpl<$Res>
    implements $RotationFailedCopyWith<$Res> {
  _$RotationFailedCopyWithImpl(this._self, this._then);

  final RotationFailed _self;
  final $Res Function(RotationFailed) _then;

/// Create a copy of Rotation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(RotationFailed(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of Rotation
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
