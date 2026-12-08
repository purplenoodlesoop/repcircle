// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'live.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Live {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Live);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Live()';
}


}

/// @nodoc
class $LiveCopyWith<$Res>  {
$LiveCopyWith(Live _, $Res Function(Live) __);
}


/// Adds pattern-matching-related methods to [Live].
extension LivePatterns on Live {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LiveIdle value)?  idle,TResult Function( LiveConnecting value)?  connecting,TResult Function( LiveOpen value)?  live,TResult Function( LiveReconnecting value)?  reconnecting,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LiveIdle() when idle != null:
return idle(_that);case LiveConnecting() when connecting != null:
return connecting(_that);case LiveOpen() when live != null:
return live(_that);case LiveReconnecting() when reconnecting != null:
return reconnecting(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LiveIdle value)  idle,required TResult Function( LiveConnecting value)  connecting,required TResult Function( LiveOpen value)  live,required TResult Function( LiveReconnecting value)  reconnecting,}){
final _that = this;
switch (_that) {
case LiveIdle():
return idle(_that);case LiveConnecting():
return connecting(_that);case LiveOpen():
return live(_that);case LiveReconnecting():
return reconnecting(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LiveIdle value)?  idle,TResult? Function( LiveConnecting value)?  connecting,TResult? Function( LiveOpen value)?  live,TResult? Function( LiveReconnecting value)?  reconnecting,}){
final _that = this;
switch (_that) {
case LiveIdle() when idle != null:
return idle(_that);case LiveConnecting() when connecting != null:
return connecting(_that);case LiveOpen() when live != null:
return live(_that);case LiveReconnecting() when reconnecting != null:
return reconnecting(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  idle,TResult Function( Snapshot? last)?  connecting,TResult Function( Snapshot snapshot)?  live,TResult Function( Snapshot? last,  Failure failure,  Duration wait)?  reconnecting,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LiveIdle() when idle != null:
return idle();case LiveConnecting() when connecting != null:
return connecting(_that.last);case LiveOpen() when live != null:
return live(_that.snapshot);case LiveReconnecting() when reconnecting != null:
return reconnecting(_that.last,_that.failure,_that.wait);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  idle,required TResult Function( Snapshot? last)  connecting,required TResult Function( Snapshot snapshot)  live,required TResult Function( Snapshot? last,  Failure failure,  Duration wait)  reconnecting,}) {final _that = this;
switch (_that) {
case LiveIdle():
return idle();case LiveConnecting():
return connecting(_that.last);case LiveOpen():
return live(_that.snapshot);case LiveReconnecting():
return reconnecting(_that.last,_that.failure,_that.wait);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  idle,TResult? Function( Snapshot? last)?  connecting,TResult? Function( Snapshot snapshot)?  live,TResult? Function( Snapshot? last,  Failure failure,  Duration wait)?  reconnecting,}) {final _that = this;
switch (_that) {
case LiveIdle() when idle != null:
return idle();case LiveConnecting() when connecting != null:
return connecting(_that.last);case LiveOpen() when live != null:
return live(_that.snapshot);case LiveReconnecting() when reconnecting != null:
return reconnecting(_that.last,_that.failure,_that.wait);case _:
  return null;

}
}

}

/// @nodoc


class LiveIdle extends Live {
  const LiveIdle(): super._();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveIdle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Live.idle()';
}


}




/// @nodoc


class LiveConnecting extends Live {
  const LiveConnecting({this.last}): super._();
  

 final  Snapshot? last;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveConnectingCopyWith<LiveConnecting> get copyWith => _$LiveConnectingCopyWithImpl<LiveConnecting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveConnecting&&(identical(other.last, last) || other.last == last));
}


@override
int get hashCode {
    return Object.hash(runtimeType,last);
}

@override
String toString() {
    return 'Live.connecting(last: $last)';
}


}

/// @nodoc
abstract mixin class $LiveConnectingCopyWith<$Res> implements $LiveCopyWith<$Res> {
  factory $LiveConnectingCopyWith(LiveConnecting value, $Res Function(LiveConnecting) _then) = _$LiveConnectingCopyWithImpl;
@useResult
$Res call({
 Snapshot? last
});




}
/// @nodoc
class _$LiveConnectingCopyWithImpl<$Res>
    implements $LiveConnectingCopyWith<$Res> {
  _$LiveConnectingCopyWithImpl(this._self, this._then);

  final LiveConnecting _self;
  final $Res Function(LiveConnecting) _then;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? last = freezed,}) {
  return _then(LiveConnecting(
last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as Snapshot?,
  ));
}


}

/// @nodoc


class LiveOpen extends Live {
  const LiveOpen(this.snapshot): super._();
  

 final  Snapshot snapshot;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveOpenCopyWith<LiveOpen> get copyWith => _$LiveOpenCopyWithImpl<LiveOpen>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveOpen&&(identical(other.snapshot, snapshot) || other.snapshot == snapshot));
}


@override
int get hashCode {
    return Object.hash(runtimeType,snapshot);
}

@override
String toString() {
    return 'Live.live(snapshot: $snapshot)';
}


}

/// @nodoc
abstract mixin class $LiveOpenCopyWith<$Res> implements $LiveCopyWith<$Res> {
  factory $LiveOpenCopyWith(LiveOpen value, $Res Function(LiveOpen) _then) = _$LiveOpenCopyWithImpl;
@useResult
$Res call({
 Snapshot snapshot
});




}
/// @nodoc
class _$LiveOpenCopyWithImpl<$Res>
    implements $LiveOpenCopyWith<$Res> {
  _$LiveOpenCopyWithImpl(this._self, this._then);

  final LiveOpen _self;
  final $Res Function(LiveOpen) _then;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? snapshot = null,}) {
  return _then(LiveOpen(
null == snapshot ? _self.snapshot : snapshot // ignore: cast_nullable_to_non_nullable
as Snapshot,
  ));
}


}

/// @nodoc


class LiveReconnecting extends Live {
  const LiveReconnecting({this.last, required this.failure, required this.wait}): super._();
  

 final  Snapshot? last;
 final  Failure failure;
 final  Duration wait;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LiveReconnectingCopyWith<LiveReconnecting> get copyWith => _$LiveReconnectingCopyWithImpl<LiveReconnecting>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LiveReconnecting&&(identical(other.last, last) || other.last == last)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.wait, wait) || other.wait == wait));
}


@override
int get hashCode {
    return Object.hash(runtimeType,last,failure,wait);
}

@override
String toString() {
    return 'Live.reconnecting(last: $last, failure: $failure, wait: $wait)';
}


}

/// @nodoc
abstract mixin class $LiveReconnectingCopyWith<$Res> implements $LiveCopyWith<$Res> {
  factory $LiveReconnectingCopyWith(LiveReconnecting value, $Res Function(LiveReconnecting) _then) = _$LiveReconnectingCopyWithImpl;
@useResult
$Res call({
 Snapshot? last, Failure failure, Duration wait
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LiveReconnectingCopyWithImpl<$Res>
    implements $LiveReconnectingCopyWith<$Res> {
  _$LiveReconnectingCopyWithImpl(this._self, this._then);

  final LiveReconnecting _self;
  final $Res Function(LiveReconnecting) _then;

/// Create a copy of Live
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? last = freezed,Object? failure = null,Object? wait = null,}) {
  return _then(LiveReconnecting(
last: freezed == last ? _self.last : last // ignore: cast_nullable_to_non_nullable
as Snapshot?,failure: null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,wait: null == wait ? _self.wait : wait // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

/// Create a copy of Live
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
