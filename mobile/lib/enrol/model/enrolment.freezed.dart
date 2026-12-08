// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enrolment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Enrolment {

 String get token; String get nickname;
/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolmentCopyWith<Enrolment> get copyWith => _$EnrolmentCopyWithImpl<Enrolment>(this as Enrolment, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Enrolment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Enrolment&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}


@override
int get hashCode {
  final _this = this as Enrolment;
  return Object.hash(runtimeType,_this.token,_this.nickname);
}

@override
String toString() {
  final _this = this as Enrolment;
  return 'Enrolment(token: ${_this.token}, nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $EnrolmentCopyWith<$Res>  {
  factory $EnrolmentCopyWith(Enrolment value, $Res Function(Enrolment) _then) = _$EnrolmentCopyWithImpl;
@useResult
$Res call({
 String token, String nickname
});




}
/// @nodoc
class _$EnrolmentCopyWithImpl<$Res>
    implements $EnrolmentCopyWith<$Res> {
  _$EnrolmentCopyWithImpl(this._self, this._then);

  final Enrolment _self;
  final $Res Function(Enrolment) _then;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? nickname = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Enrolment].
extension EnrolmentPatterns on Enrolment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CreateEnrolment value)?  create,TResult Function( JoinEnrolment value)?  join,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CreateEnrolment() when create != null:
return create(_that);case JoinEnrolment() when join != null:
return join(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CreateEnrolment value)  create,required TResult Function( JoinEnrolment value)  join,}){
final _that = this;
switch (_that) {
case CreateEnrolment():
return create(_that);case JoinEnrolment():
return join(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CreateEnrolment value)?  create,TResult? Function( JoinEnrolment value)?  join,}){
final _that = this;
switch (_that) {
case CreateEnrolment() when create != null:
return create(_that);case JoinEnrolment() when join != null:
return join(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String token,  String name,  String nickname,  String timezone)?  create,TResult Function( String token,  String invite,  String nickname)?  join,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateEnrolment() when create != null:
return create(_that.token,_that.name,_that.nickname,_that.timezone);case JoinEnrolment() when join != null:
return join(_that.token,_that.invite,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String token,  String name,  String nickname,  String timezone)  create,required TResult Function( String token,  String invite,  String nickname)  join,}) {final _that = this;
switch (_that) {
case CreateEnrolment():
return create(_that.token,_that.name,_that.nickname,_that.timezone);case JoinEnrolment():
return join(_that.token,_that.invite,_that.nickname);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String token,  String name,  String nickname,  String timezone)?  create,TResult? Function( String token,  String invite,  String nickname)?  join,}) {final _that = this;
switch (_that) {
case CreateEnrolment() when create != null:
return create(_that.token,_that.name,_that.nickname,_that.timezone);case JoinEnrolment() when join != null:
return join(_that.token,_that.invite,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc


class CreateEnrolment extends Enrolment {
  const CreateEnrolment({required this.token, required this.name, required this.nickname, required this.timezone}): super._();
  

@override final  String token;
 final  String name;
@override final  String nickname;
 final  String timezone;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateEnrolmentCopyWith<CreateEnrolment> get copyWith => _$CreateEnrolmentCopyWithImpl<CreateEnrolment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateEnrolment&&(identical(other.token, token) || other.token == token)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,token,name,nickname,timezone);
}

@override
String toString() {
    return 'Enrolment.create(token: $token, name: $name, nickname: $nickname, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $CreateEnrolmentCopyWith<$Res> implements $EnrolmentCopyWith<$Res> {
  factory $CreateEnrolmentCopyWith(CreateEnrolment value, $Res Function(CreateEnrolment) _then) = _$CreateEnrolmentCopyWithImpl;
@override @useResult
$Res call({
 String token, String name, String nickname, String timezone
});




}
/// @nodoc
class _$CreateEnrolmentCopyWithImpl<$Res>
    implements $CreateEnrolmentCopyWith<$Res> {
  _$CreateEnrolmentCopyWithImpl(this._self, this._then);

  final CreateEnrolment _self;
  final $Res Function(CreateEnrolment) _then;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? name = null,Object? nickname = null,Object? timezone = null,}) {
  return _then(CreateEnrolment(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class JoinEnrolment extends Enrolment {
  const JoinEnrolment({required this.token, required this.invite, required this.nickname}): super._();
  

@override final  String token;
 final  String invite;
@override final  String nickname;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinEnrolmentCopyWith<JoinEnrolment> get copyWith => _$JoinEnrolmentCopyWithImpl<JoinEnrolment>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinEnrolment&&(identical(other.token, token) || other.token == token)&&(identical(other.invite, invite) || other.invite == invite)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode {
    return Object.hash(runtimeType,token,invite,nickname);
}

@override
String toString() {
    return 'Enrolment.join(token: $token, invite: $invite, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $JoinEnrolmentCopyWith<$Res> implements $EnrolmentCopyWith<$Res> {
  factory $JoinEnrolmentCopyWith(JoinEnrolment value, $Res Function(JoinEnrolment) _then) = _$JoinEnrolmentCopyWithImpl;
@override @useResult
$Res call({
 String token, String invite, String nickname
});




}
/// @nodoc
class _$JoinEnrolmentCopyWithImpl<$Res>
    implements $JoinEnrolmentCopyWith<$Res> {
  _$JoinEnrolmentCopyWithImpl(this._self, this._then);

  final JoinEnrolment _self;
  final $Res Function(JoinEnrolment) _then;

/// Create a copy of Enrolment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? invite = null,Object? nickname = null,}) {
  return _then(JoinEnrolment(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,invite: null == invite ? _self.invite : invite // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$EnrolRequest {

 String get nickname;
/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EnrolRequestCopyWith<EnrolRequest> get copyWith => _$EnrolRequestCopyWithImpl<EnrolRequest>(this as EnrolRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as EnrolRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EnrolRequest&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname));
}


@override
int get hashCode {
  final _this = this as EnrolRequest;
  return Object.hash(runtimeType,_this.nickname);
}

@override
String toString() {
  final _this = this as EnrolRequest;
  return 'EnrolRequest(nickname: ${_this.nickname})';
}


}

/// @nodoc
abstract mixin class $EnrolRequestCopyWith<$Res>  {
  factory $EnrolRequestCopyWith(EnrolRequest value, $Res Function(EnrolRequest) _then) = _$EnrolRequestCopyWithImpl;
@useResult
$Res call({
 String nickname
});




}
/// @nodoc
class _$EnrolRequestCopyWithImpl<$Res>
    implements $EnrolRequestCopyWith<$Res> {
  _$EnrolRequestCopyWithImpl(this._self, this._then);

  final EnrolRequest _self;
  final $Res Function(EnrolRequest) _then;

/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? nickname = null,}) {
  return _then(_self.copyWith(
nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [EnrolRequest].
extension EnrolRequestPatterns on EnrolRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CreateEnrol value)?  create,TResult Function( JoinEnrol value)?  join,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CreateEnrol() when create != null:
return create(_that);case JoinEnrol() when join != null:
return join(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CreateEnrol value)  create,required TResult Function( JoinEnrol value)  join,}){
final _that = this;
switch (_that) {
case CreateEnrol():
return create(_that);case JoinEnrol():
return join(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CreateEnrol value)?  create,TResult? Function( JoinEnrol value)?  join,}){
final _that = this;
switch (_that) {
case CreateEnrol() when create != null:
return create(_that);case JoinEnrol() when join != null:
return join(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name,  String nickname,  String timezone)?  create,TResult Function( String invite,  String nickname)?  join,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CreateEnrol() when create != null:
return create(_that.name,_that.nickname,_that.timezone);case JoinEnrol() when join != null:
return join(_that.invite,_that.nickname);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name,  String nickname,  String timezone)  create,required TResult Function( String invite,  String nickname)  join,}) {final _that = this;
switch (_that) {
case CreateEnrol():
return create(_that.name,_that.nickname,_that.timezone);case JoinEnrol():
return join(_that.invite,_that.nickname);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name,  String nickname,  String timezone)?  create,TResult? Function( String invite,  String nickname)?  join,}) {final _that = this;
switch (_that) {
case CreateEnrol() when create != null:
return create(_that.name,_that.nickname,_that.timezone);case JoinEnrol() when join != null:
return join(_that.invite,_that.nickname);case _:
  return null;

}
}

}

/// @nodoc


class CreateEnrol extends EnrolRequest {
  const CreateEnrol({required this.name, required this.nickname, required this.timezone}): super._();
  

 final  String name;
@override final  String nickname;
 final  String timezone;

/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateEnrolCopyWith<CreateEnrol> get copyWith => _$CreateEnrolCopyWithImpl<CreateEnrol>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateEnrol&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.timezone, timezone) || other.timezone == timezone));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,nickname,timezone);
}

@override
String toString() {
    return 'EnrolRequest.create(name: $name, nickname: $nickname, timezone: $timezone)';
}


}

/// @nodoc
abstract mixin class $CreateEnrolCopyWith<$Res> implements $EnrolRequestCopyWith<$Res> {
  factory $CreateEnrolCopyWith(CreateEnrol value, $Res Function(CreateEnrol) _then) = _$CreateEnrolCopyWithImpl;
@override @useResult
$Res call({
 String name, String nickname, String timezone
});




}
/// @nodoc
class _$CreateEnrolCopyWithImpl<$Res>
    implements $CreateEnrolCopyWith<$Res> {
  _$CreateEnrolCopyWithImpl(this._self, this._then);

  final CreateEnrol _self;
  final $Res Function(CreateEnrol) _then;

/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? nickname = null,Object? timezone = null,}) {
  return _then(CreateEnrol(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,timezone: null == timezone ? _self.timezone : timezone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class JoinEnrol extends EnrolRequest {
  const JoinEnrol({required this.invite, required this.nickname}): super._();
  

 final  String invite;
@override final  String nickname;

/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JoinEnrolCopyWith<JoinEnrol> get copyWith => _$JoinEnrolCopyWithImpl<JoinEnrol>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JoinEnrol&&(identical(other.invite, invite) || other.invite == invite)&&(identical(other.nickname, nickname) || other.nickname == nickname));
}


@override
int get hashCode {
    return Object.hash(runtimeType,invite,nickname);
}

@override
String toString() {
    return 'EnrolRequest.join(invite: $invite, nickname: $nickname)';
}


}

/// @nodoc
abstract mixin class $JoinEnrolCopyWith<$Res> implements $EnrolRequestCopyWith<$Res> {
  factory $JoinEnrolCopyWith(JoinEnrol value, $Res Function(JoinEnrol) _then) = _$JoinEnrolCopyWithImpl;
@override @useResult
$Res call({
 String invite, String nickname
});




}
/// @nodoc
class _$JoinEnrolCopyWithImpl<$Res>
    implements $JoinEnrolCopyWith<$Res> {
  _$JoinEnrolCopyWithImpl(this._self, this._then);

  final JoinEnrol _self;
  final $Res Function(JoinEnrol) _then;

/// Create a copy of EnrolRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? invite = null,Object? nickname = null,}) {
  return _then(JoinEnrol(
invite: null == invite ? _self.invite : invite // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
