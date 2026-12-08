// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'outbox.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Pending {

 LogEntry get entry; Failure? get failure; bool get awaitingDay;
/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PendingCopyWith<Pending> get copyWith => _$PendingCopyWithImpl<Pending>(this as Pending, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Pending;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Pending&&(identical(other.entry, _this.entry) || other.entry == _this.entry)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.awaitingDay, _this.awaitingDay) || other.awaitingDay == _this.awaitingDay));
}


@override
int get hashCode {
  final _this = this as Pending;
  return Object.hash(runtimeType,_this.entry,_this.failure,_this.awaitingDay);
}

@override
String toString() {
  final _this = this as Pending;
  return 'Pending(entry: ${_this.entry}, failure: ${_this.failure}, awaitingDay: ${_this.awaitingDay})';
}


}

/// @nodoc
abstract mixin class $PendingCopyWith<$Res>  {
  factory $PendingCopyWith(Pending value, $Res Function(Pending) _then) = _$PendingCopyWithImpl;
@useResult
$Res call({
 LogEntry entry, Failure? failure, bool awaitingDay
});


$LogEntryCopyWith<$Res> get entry;$FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class _$PendingCopyWithImpl<$Res>
    implements $PendingCopyWith<$Res> {
  _$PendingCopyWithImpl(this._self, this._then);

  final Pending _self;
  final $Res Function(Pending) _then;

/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entry = null,Object? failure = freezed,Object? awaitingDay = null,}) {
  return _then(Pending(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as LogEntry,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,awaitingDay: null == awaitingDay ? _self.awaitingDay : awaitingDay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogEntryCopyWith<$Res> get entry {
  
  return $LogEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}


/// Adds pattern-matching-related methods to [Pending].
extension PendingPatterns on Pending {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Pending value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Pending() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Pending value)  $default,){
final _that = this;
switch (_that) {
case _Pending():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Pending value)?  $default,){
final _that = this;
switch (_that) {
case _Pending() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LogEntry entry,  Failure? failure,  bool awaitingDay)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Pending() when $default != null:
return $default(_that.entry,_that.failure,_that.awaitingDay);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LogEntry entry,  Failure? failure,  bool awaitingDay)  $default,) {final _that = this;
switch (_that) {
case _Pending():
return $default(_that.entry,_that.failure,_that.awaitingDay);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LogEntry entry,  Failure? failure,  bool awaitingDay)?  $default,) {final _that = this;
switch (_that) {
case _Pending() when $default != null:
return $default(_that.entry,_that.failure,_that.awaitingDay);case _:
  return null;

}
}

}

/// @nodoc


class _Pending implements Pending {
  const _Pending({required this.entry, this.failure, this.awaitingDay = false});
  

@override final  LogEntry entry;
@override final  Failure? failure;
@override@JsonKey() final  bool awaitingDay;

/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PendingCopyWith<_Pending> get copyWith => __$PendingCopyWithImpl<_Pending>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Pending&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.awaitingDay, awaitingDay) || other.awaitingDay == awaitingDay));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entry,failure,awaitingDay);
}

@override
String toString() {
    return 'Pending(entry: $entry, failure: $failure, awaitingDay: $awaitingDay)';
}


}

/// @nodoc
abstract mixin class _$PendingCopyWith<$Res> implements $PendingCopyWith<$Res> {
  factory _$PendingCopyWith(_Pending value, $Res Function(_Pending) _then) = __$PendingCopyWithImpl;
@override @useResult
$Res call({
 LogEntry entry, Failure? failure, bool awaitingDay
});


@override $LogEntryCopyWith<$Res> get entry;@override $FailureCopyWith<$Res>? get failure;

}
/// @nodoc
class __$PendingCopyWithImpl<$Res>
    implements _$PendingCopyWith<$Res> {
  __$PendingCopyWithImpl(this._self, this._then);

  final _Pending _self;
  final $Res Function(_Pending) _then;

/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entry = null,Object? failure = freezed,Object? awaitingDay = null,}) {
  return _then(_Pending(
entry: null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as LogEntry,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,awaitingDay: null == awaitingDay ? _self.awaitingDay : awaitingDay // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogEntryCopyWith<$Res> get entry {
  
  return $LogEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}/// Create a copy of Pending
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FailureCopyWith<$Res>? get failure {
    if (_self.failure == null) {
    return null;
  }

  return $FailureCopyWith<$Res>(_self.failure!, (value) {
    return _then(_self.copyWith(failure: value));
  });
}
}

/// @nodoc
mixin _$Notice {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Notice);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'Notice()';
}


}

/// @nodoc
class $NoticeCopyWith<$Res>  {
$NoticeCopyWith(Notice _, $Res Function(Notice) __);
}


/// Adds pattern-matching-related methods to [Notice].
extension NoticePatterns on Notice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( DayOver value)?  dayOver,TResult Function( LogRefused value)?  refused,TResult Function( LogUnsaved value)?  unsaved,required TResult orElse(),}){
final _that = this;
switch (_that) {
case DayOver() when dayOver != null:
return dayOver(_that);case LogRefused() when refused != null:
return refused(_that);case LogUnsaved() when unsaved != null:
return unsaved(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( DayOver value)  dayOver,required TResult Function( LogRefused value)  refused,required TResult Function( LogUnsaved value)  unsaved,}){
final _that = this;
switch (_that) {
case DayOver():
return dayOver(_that);case LogRefused():
return refused(_that);case LogUnsaved():
return unsaved(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( DayOver value)?  dayOver,TResult? Function( LogRefused value)?  refused,TResult? Function( LogUnsaved value)?  unsaved,}){
final _that = this;
switch (_that) {
case DayOver() when dayOver != null:
return dayOver(_that);case LogRefused() when refused != null:
return refused(_that);case LogUnsaved() when unsaved != null:
return unsaved(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( LogEntry entry)?  dayOver,TResult Function( LogEntry entry,  Failure failure)?  refused,TResult Function( Failure failure)?  unsaved,required TResult orElse(),}) {final _that = this;
switch (_that) {
case DayOver() when dayOver != null:
return dayOver(_that.entry);case LogRefused() when refused != null:
return refused(_that.entry,_that.failure);case LogUnsaved() when unsaved != null:
return unsaved(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( LogEntry entry)  dayOver,required TResult Function( LogEntry entry,  Failure failure)  refused,required TResult Function( Failure failure)  unsaved,}) {final _that = this;
switch (_that) {
case DayOver():
return dayOver(_that.entry);case LogRefused():
return refused(_that.entry,_that.failure);case LogUnsaved():
return unsaved(_that.failure);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( LogEntry entry)?  dayOver,TResult? Function( LogEntry entry,  Failure failure)?  refused,TResult? Function( Failure failure)?  unsaved,}) {final _that = this;
switch (_that) {
case DayOver() when dayOver != null:
return dayOver(_that.entry);case LogRefused() when refused != null:
return refused(_that.entry,_that.failure);case LogUnsaved() when unsaved != null:
return unsaved(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class DayOver extends Notice {
  const DayOver(this.entry): super._();
  

 final  LogEntry entry;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DayOverCopyWith<DayOver> get copyWith => _$DayOverCopyWithImpl<DayOver>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DayOver&&(identical(other.entry, entry) || other.entry == entry));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entry);
}

@override
String toString() {
    return 'Notice.dayOver(entry: $entry)';
}


}

/// @nodoc
abstract mixin class $DayOverCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $DayOverCopyWith(DayOver value, $Res Function(DayOver) _then) = _$DayOverCopyWithImpl;
@useResult
$Res call({
 LogEntry entry
});


$LogEntryCopyWith<$Res> get entry;

}
/// @nodoc
class _$DayOverCopyWithImpl<$Res>
    implements $DayOverCopyWith<$Res> {
  _$DayOverCopyWithImpl(this._self, this._then);

  final DayOver _self;
  final $Res Function(DayOver) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,}) {
  return _then(DayOver(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as LogEntry,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogEntryCopyWith<$Res> get entry {
  
  return $LogEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}
}

/// @nodoc


class LogRefused extends Notice {
  const LogRefused(this.entry, this.failure): super._();
  

 final  LogEntry entry;
 final  Failure failure;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogRefusedCopyWith<LogRefused> get copyWith => _$LogRefusedCopyWithImpl<LogRefused>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LogRefused&&(identical(other.entry, entry) || other.entry == entry)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,entry,failure);
}

@override
String toString() {
    return 'Notice.refused(entry: $entry, failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LogRefusedCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $LogRefusedCopyWith(LogRefused value, $Res Function(LogRefused) _then) = _$LogRefusedCopyWithImpl;
@useResult
$Res call({
 LogEntry entry, Failure failure
});


$LogEntryCopyWith<$Res> get entry;$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LogRefusedCopyWithImpl<$Res>
    implements $LogRefusedCopyWith<$Res> {
  _$LogRefusedCopyWithImpl(this._self, this._then);

  final LogRefused _self;
  final $Res Function(LogRefused) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? entry = null,Object? failure = null,}) {
  return _then(LogRefused(
null == entry ? _self.entry : entry // ignore: cast_nullable_to_non_nullable
as LogEntry,null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogEntryCopyWith<$Res> get entry {
  
  return $LogEntryCopyWith<$Res>(_self.entry, (value) {
    return _then(_self.copyWith(entry: value));
  });
}/// Create a copy of Notice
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


class LogUnsaved extends Notice {
  const LogUnsaved(this.failure): super._();
  

 final  Failure failure;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogUnsavedCopyWith<LogUnsaved> get copyWith => _$LogUnsavedCopyWithImpl<LogUnsaved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LogUnsaved&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,failure);
}

@override
String toString() {
    return 'Notice.unsaved(failure: $failure)';
}


}

/// @nodoc
abstract mixin class $LogUnsavedCopyWith<$Res> implements $NoticeCopyWith<$Res> {
  factory $LogUnsavedCopyWith(LogUnsaved value, $Res Function(LogUnsaved) _then) = _$LogUnsavedCopyWithImpl;
@useResult
$Res call({
 Failure failure
});


$FailureCopyWith<$Res> get failure;

}
/// @nodoc
class _$LogUnsavedCopyWithImpl<$Res>
    implements $LogUnsavedCopyWith<$Res> {
  _$LogUnsavedCopyWithImpl(this._self, this._then);

  final LogUnsaved _self;
  final $Res Function(LogUnsaved) _then;

/// Create a copy of Notice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(LogUnsaved(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}

/// Create a copy of Notice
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
mixin _$Outbox {

 IList<Pending> get pending; IList<Notice> get notices;
/// Create a copy of Outbox
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutboxCopyWith<Outbox> get copyWith => _$OutboxCopyWithImpl<Outbox>(this as Outbox, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Outbox;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Outbox&&const DeepCollectionEquality().equals(other.pending, _this.pending)&&const DeepCollectionEquality().equals(other.notices, _this.notices));
}


@override
int get hashCode {
  final _this = this as Outbox;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.pending),const DeepCollectionEquality().hash(_this.notices));
}

@override
String toString() {
  final _this = this as Outbox;
  return 'Outbox(pending: ${_this.pending}, notices: ${_this.notices})';
}


}

/// @nodoc
abstract mixin class $OutboxCopyWith<$Res>  {
  factory $OutboxCopyWith(Outbox value, $Res Function(Outbox) _then) = _$OutboxCopyWithImpl;
@useResult
$Res call({
 IList<Pending> pending, IList<Notice> notices
});




}
/// @nodoc
class _$OutboxCopyWithImpl<$Res>
    implements $OutboxCopyWith<$Res> {
  _$OutboxCopyWithImpl(this._self, this._then);

  final Outbox _self;
  final $Res Function(Outbox) _then;

/// Create a copy of Outbox
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pending = null,Object? notices = null,}) {
  return _then(Outbox(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as IList<Pending>,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as IList<Notice>,
  ));
}

}


/// Adds pattern-matching-related methods to [Outbox].
extension OutboxPatterns on Outbox {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Outbox value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Outbox() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Outbox value)  $default,){
final _that = this;
switch (_that) {
case _Outbox():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Outbox value)?  $default,){
final _that = this;
switch (_that) {
case _Outbox() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( IList<Pending> pending,  IList<Notice> notices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Outbox() when $default != null:
return $default(_that.pending,_that.notices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( IList<Pending> pending,  IList<Notice> notices)  $default,) {final _that = this;
switch (_that) {
case _Outbox():
return $default(_that.pending,_that.notices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( IList<Pending> pending,  IList<Notice> notices)?  $default,) {final _that = this;
switch (_that) {
case _Outbox() when $default != null:
return $default(_that.pending,_that.notices);case _:
  return null;

}
}

}

/// @nodoc


class _Outbox extends Outbox {
  const _Outbox({required this.pending, required this.notices}): super._();
  

@override final  IList<Pending> pending;
@override final  IList<Notice> notices;

/// Create a copy of Outbox
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutboxCopyWith<_Outbox> get copyWith => __$OutboxCopyWithImpl<_Outbox>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Outbox&&const DeepCollectionEquality().equals(other.pending, pending)&&const DeepCollectionEquality().equals(other.notices, notices));
}


@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(pending),const DeepCollectionEquality().hash(notices));
}

@override
String toString() {
    return 'Outbox(pending: $pending, notices: $notices)';
}


}

/// @nodoc
abstract mixin class _$OutboxCopyWith<$Res> implements $OutboxCopyWith<$Res> {
  factory _$OutboxCopyWith(_Outbox value, $Res Function(_Outbox) _then) = __$OutboxCopyWithImpl;
@override @useResult
$Res call({
 IList<Pending> pending, IList<Notice> notices
});




}
/// @nodoc
class __$OutboxCopyWithImpl<$Res>
    implements _$OutboxCopyWith<$Res> {
  __$OutboxCopyWithImpl(this._self, this._then);

  final _Outbox _self;
  final $Res Function(_Outbox) _then;

/// Create a copy of Outbox
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pending = null,Object? notices = null,}) {
  return _then(_Outbox(
pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as IList<Pending>,notices: null == notices ? _self.notices : notices // ignore: cast_nullable_to_non_nullable
as IList<Notice>,
  ));
}


}

// dart format on
