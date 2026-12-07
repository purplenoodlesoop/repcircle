// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'circle.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Circle {

 String get groupId; String get memberId; String get token; String get invite; String get name; String get nickname; bool get creator;
/// Create a copy of Circle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CircleCopyWith<Circle> get copyWith => _$CircleCopyWithImpl<Circle>(this as Circle, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Circle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Circle&&(identical(other.groupId, _this.groupId) || other.groupId == _this.groupId)&&(identical(other.memberId, _this.memberId) || other.memberId == _this.memberId)&&(identical(other.token, _this.token) || other.token == _this.token)&&(identical(other.invite, _this.invite) || other.invite == _this.invite)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.nickname, _this.nickname) || other.nickname == _this.nickname)&&(identical(other.creator, _this.creator) || other.creator == _this.creator));
}


@override
int get hashCode {
  final _this = this as Circle;
  return Object.hash(runtimeType,_this.groupId,_this.memberId,_this.token,_this.invite,_this.name,_this.nickname,_this.creator);
}

@override
String toString() {
  final _this = this as Circle;
  return 'Circle(groupId: ${_this.groupId}, memberId: ${_this.memberId}, token: ${_this.token}, invite: ${_this.invite}, name: ${_this.name}, nickname: ${_this.nickname}, creator: ${_this.creator})';
}


}

/// @nodoc
abstract mixin class $CircleCopyWith<$Res>  {
  factory $CircleCopyWith(Circle value, $Res Function(Circle) _then) = _$CircleCopyWithImpl;
@useResult
$Res call({
 String groupId, String memberId, String token, String invite, String name, String nickname, bool creator
});




}
/// @nodoc
class _$CircleCopyWithImpl<$Res>
    implements $CircleCopyWith<$Res> {
  _$CircleCopyWithImpl(this._self, this._then);

  final Circle _self;
  final $Res Function(Circle) _then;

/// Create a copy of Circle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? groupId = null,Object? memberId = null,Object? token = null,Object? invite = null,Object? name = null,Object? nickname = null,Object? creator = null,}) {
  return _then(Circle(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,invite: null == invite ? _self.invite : invite // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Circle].
extension CirclePatterns on Circle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Circle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Circle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Circle value)  $default,){
final _that = this;
switch (_that) {
case _Circle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Circle value)?  $default,){
final _that = this;
switch (_that) {
case _Circle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String groupId,  String memberId,  String token,  String invite,  String name,  String nickname,  bool creator)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Circle() when $default != null:
return $default(_that.groupId,_that.memberId,_that.token,_that.invite,_that.name,_that.nickname,_that.creator);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String groupId,  String memberId,  String token,  String invite,  String name,  String nickname,  bool creator)  $default,) {final _that = this;
switch (_that) {
case _Circle():
return $default(_that.groupId,_that.memberId,_that.token,_that.invite,_that.name,_that.nickname,_that.creator);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String groupId,  String memberId,  String token,  String invite,  String name,  String nickname,  bool creator)?  $default,) {final _that = this;
switch (_that) {
case _Circle() when $default != null:
return $default(_that.groupId,_that.memberId,_that.token,_that.invite,_that.name,_that.nickname,_that.creator);case _:
  return null;

}
}

}

/// @nodoc


class _Circle extends Circle {
  const _Circle({required this.groupId, required this.memberId, required this.token, required this.invite, required this.name, required this.nickname, required this.creator}): super._();
  

@override final  String groupId;
@override final  String memberId;
@override final  String token;
@override final  String invite;
@override final  String name;
@override final  String nickname;
@override final  bool creator;

/// Create a copy of Circle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CircleCopyWith<_Circle> get copyWith => __$CircleCopyWithImpl<_Circle>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Circle&&(identical(other.groupId, groupId) || other.groupId == groupId)&&(identical(other.memberId, memberId) || other.memberId == memberId)&&(identical(other.token, token) || other.token == token)&&(identical(other.invite, invite) || other.invite == invite)&&(identical(other.name, name) || other.name == name)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.creator, creator) || other.creator == creator));
}


@override
int get hashCode {
    return Object.hash(runtimeType,groupId,memberId,token,invite,name,nickname,creator);
}

@override
String toString() {
    return 'Circle(groupId: $groupId, memberId: $memberId, token: $token, invite: $invite, name: $name, nickname: $nickname, creator: $creator)';
}


}

/// @nodoc
abstract mixin class _$CircleCopyWith<$Res> implements $CircleCopyWith<$Res> {
  factory _$CircleCopyWith(_Circle value, $Res Function(_Circle) _then) = __$CircleCopyWithImpl;
@override @useResult
$Res call({
 String groupId, String memberId, String token, String invite, String name, String nickname, bool creator
});




}
/// @nodoc
class __$CircleCopyWithImpl<$Res>
    implements _$CircleCopyWith<$Res> {
  __$CircleCopyWithImpl(this._self, this._then);

  final _Circle _self;
  final $Res Function(_Circle) _then;

/// Create a copy of Circle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? groupId = null,Object? memberId = null,Object? token = null,Object? invite = null,Object? name = null,Object? nickname = null,Object? creator = null,}) {
  return _then(_Circle(
groupId: null == groupId ? _self.groupId : groupId // ignore: cast_nullable_to_non_nullable
as String,memberId: null == memberId ? _self.memberId : memberId // ignore: cast_nullable_to_non_nullable
as String,token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,invite: null == invite ? _self.invite : invite // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,creator: null == creator ? _self.creator : creator // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$Circles {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Circles);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Circles()';
}


}

/// @nodoc
class $CirclesCopyWith<$Res>  {
$CirclesCopyWith(Circles _, $Res Function(Circles) __);
}


/// Adds pattern-matching-related methods to [Circles].
extension CirclesPatterns on Circles {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CirclesLoading value)?  loading,TResult Function( CirclesLoaded value)?  loaded,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CirclesLoading() when loading != null:
return loading(_that);case CirclesLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CirclesLoading value)  loading,required TResult Function( CirclesLoaded value)  loaded,}){
final _that = this;
switch (_that) {
case CirclesLoading():
return loading(_that);case CirclesLoaded():
return loaded(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CirclesLoading value)?  loading,TResult? Function( CirclesLoaded value)?  loaded,}){
final _that = this;
switch (_that) {
case CirclesLoading() when loading != null:
return loading(_that);case CirclesLoaded() when loaded != null:
return loaded(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( IList<Circle> all)?  loaded,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CirclesLoading() when loading != null:
return loading();case CirclesLoaded() when loaded != null:
return loaded(_that.all);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( IList<Circle> all)  loaded,}) {final _that = this;
switch (_that) {
case CirclesLoading():
return loading();case CirclesLoaded():
return loaded(_that.all);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( IList<Circle> all)?  loaded,}) {final _that = this;
switch (_that) {
case CirclesLoading() when loading != null:
return loading();case CirclesLoaded() when loaded != null:
return loaded(_that.all);case _:
  return null;

}
}

}

/// @nodoc


class CirclesLoading extends Circles {
  const CirclesLoading(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CirclesLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Circles.loading()';
}


}




/// @nodoc


class CirclesLoaded extends Circles {
  const CirclesLoaded(this.all): super._();
  

 final  IList<Circle> all;

/// Create a copy of Circles
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CirclesLoadedCopyWith<CirclesLoaded> get copyWith => _$CirclesLoadedCopyWithImpl<CirclesLoaded>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CirclesLoaded&&const DeepCollectionEquality().equals(other.all, all));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(all));
}

@override
String toString() {
    return 'Circles.loaded(all: $all)';
}


}

/// @nodoc
abstract mixin class $CirclesLoadedCopyWith<$Res> implements $CirclesCopyWith<$Res> {
  factory $CirclesLoadedCopyWith(CirclesLoaded value, $Res Function(CirclesLoaded) _then) = _$CirclesLoadedCopyWithImpl;
@useResult
$Res call({
 IList<Circle> all
});




}
/// @nodoc
class _$CirclesLoadedCopyWithImpl<$Res>
    implements $CirclesLoadedCopyWith<$Res> {
  _$CirclesLoadedCopyWithImpl(this._self, this._then);

  final CirclesLoaded _self;
  final $Res Function(CirclesLoaded) _then;

/// Create a copy of Circles
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? all = null,}) {
  return _then(CirclesLoaded(
null == all ? _self.all : all // ignore: cast_nullable_to_non_nullable
as IList<Circle>,
  ));
}


}

// dart format on
