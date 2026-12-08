// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Failure {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Failure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Failure()';
}


}

/// @nodoc
class $FailureCopyWith<$Res>  {
$FailureCopyWith(Failure _, $Res Function(Failure) __);
}


/// Adds pattern-matching-related methods to [Failure].
extension FailurePatterns on Failure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( TransportFailure value)?  transport,TResult Function( OutdatedFailure value)?  outdated,TResult Function( RefusedFailure value)?  refused,TResult Function( LocalFailure value)?  local,required TResult orElse(),}){
final _that = this;
switch (_that) {
case TransportFailure() when transport != null:
return transport(_that);case OutdatedFailure() when outdated != null:
return outdated(_that);case RefusedFailure() when refused != null:
return refused(_that);case LocalFailure() when local != null:
return local(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( TransportFailure value)  transport,required TResult Function( OutdatedFailure value)  outdated,required TResult Function( RefusedFailure value)  refused,required TResult Function( LocalFailure value)  local,}){
final _that = this;
switch (_that) {
case TransportFailure():
return transport(_that);case OutdatedFailure():
return outdated(_that);case RefusedFailure():
return refused(_that);case LocalFailure():
return local(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( TransportFailure value)?  transport,TResult? Function( OutdatedFailure value)?  outdated,TResult? Function( RefusedFailure value)?  refused,TResult? Function( LocalFailure value)?  local,}){
final _that = this;
switch (_that) {
case TransportFailure() when transport != null:
return transport(_that);case OutdatedFailure() when outdated != null:
return outdated(_that);case RefusedFailure() when refused != null:
return refused(_that);case LocalFailure() when local != null:
return local(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String code,  String detail)?  transport,TResult Function()?  outdated,TResult Function( int code,  String codeName,  String detail)?  refused,TResult Function( String detail)?  local,required TResult orElse(),}) {final _that = this;
switch (_that) {
case TransportFailure() when transport != null:
return transport(_that.code,_that.detail);case OutdatedFailure() when outdated != null:
return outdated();case RefusedFailure() when refused != null:
return refused(_that.code,_that.codeName,_that.detail);case LocalFailure() when local != null:
return local(_that.detail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String code,  String detail)  transport,required TResult Function()  outdated,required TResult Function( int code,  String codeName,  String detail)  refused,required TResult Function( String detail)  local,}) {final _that = this;
switch (_that) {
case TransportFailure():
return transport(_that.code,_that.detail);case OutdatedFailure():
return outdated();case RefusedFailure():
return refused(_that.code,_that.codeName,_that.detail);case LocalFailure():
return local(_that.detail);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String code,  String detail)?  transport,TResult? Function()?  outdated,TResult? Function( int code,  String codeName,  String detail)?  refused,TResult? Function( String detail)?  local,}) {final _that = this;
switch (_that) {
case TransportFailure() when transport != null:
return transport(_that.code,_that.detail);case OutdatedFailure() when outdated != null:
return outdated();case RefusedFailure() when refused != null:
return refused(_that.code,_that.codeName,_that.detail);case LocalFailure() when local != null:
return local(_that.detail);case _:
  return null;

}
}

}

/// @nodoc


class TransportFailure extends Failure {
  const TransportFailure({required this.code, required this.detail}): super._();
  

 final  String code;
 final  String detail;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TransportFailureCopyWith<TransportFailure> get copyWith => _$TransportFailureCopyWithImpl<TransportFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TransportFailure&&(identical(other.code, code) || other.code == code)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,detail);
}

@override
String toString() {
    return 'Failure.transport(code: $code, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $TransportFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $TransportFailureCopyWith(TransportFailure value, $Res Function(TransportFailure) _then) = _$TransportFailureCopyWithImpl;
@useResult
$Res call({
 String code, String detail
});




}
/// @nodoc
class _$TransportFailureCopyWithImpl<$Res>
    implements $TransportFailureCopyWith<$Res> {
  _$TransportFailureCopyWithImpl(this._self, this._then);

  final TransportFailure _self;
  final $Res Function(TransportFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? detail = null,}) {
  return _then(TransportFailure(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class OutdatedFailure extends Failure {
  const OutdatedFailure(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is OutdatedFailure);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Failure.outdated()';
}


}




/// @nodoc


class RefusedFailure extends Failure {
  const RefusedFailure({required this.code, required this.codeName, required this.detail}): super._();
  

 final  int code;
 final  String codeName;
 final  String detail;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RefusedFailureCopyWith<RefusedFailure> get copyWith => _$RefusedFailureCopyWithImpl<RefusedFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is RefusedFailure&&(identical(other.code, code) || other.code == code)&&(identical(other.codeName, codeName) || other.codeName == codeName)&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,codeName,detail);
}

@override
String toString() {
    return 'Failure.refused(code: $code, codeName: $codeName, detail: $detail)';
}


}

/// @nodoc
abstract mixin class $RefusedFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $RefusedFailureCopyWith(RefusedFailure value, $Res Function(RefusedFailure) _then) = _$RefusedFailureCopyWithImpl;
@useResult
$Res call({
 int code, String codeName, String detail
});




}
/// @nodoc
class _$RefusedFailureCopyWithImpl<$Res>
    implements $RefusedFailureCopyWith<$Res> {
  _$RefusedFailureCopyWithImpl(this._self, this._then);

  final RefusedFailure _self;
  final $Res Function(RefusedFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? code = null,Object? codeName = null,Object? detail = null,}) {
  return _then(RefusedFailure(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as int,codeName: null == codeName ? _self.codeName : codeName // ignore: cast_nullable_to_non_nullable
as String,detail: null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LocalFailure extends Failure {
  const LocalFailure(this.detail): super._();
  

 final  String detail;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalFailureCopyWith<LocalFailure> get copyWith => _$LocalFailureCopyWithImpl<LocalFailure>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalFailure&&(identical(other.detail, detail) || other.detail == detail));
}


@override
int get hashCode {
    return Object.hash(runtimeType,detail);
}

@override
String toString() {
    return 'Failure.local(detail: $detail)';
}


}

/// @nodoc
abstract mixin class $LocalFailureCopyWith<$Res> implements $FailureCopyWith<$Res> {
  factory $LocalFailureCopyWith(LocalFailure value, $Res Function(LocalFailure) _then) = _$LocalFailureCopyWithImpl;
@useResult
$Res call({
 String detail
});




}
/// @nodoc
class _$LocalFailureCopyWithImpl<$Res>
    implements $LocalFailureCopyWith<$Res> {
  _$LocalFailureCopyWithImpl(this._self, this._then);

  final LocalFailure _self;
  final $Res Function(LocalFailure) _then;

/// Create a copy of Failure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? detail = null,}) {
  return _then(LocalFailure(
null == detail ? _self.detail : detail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
