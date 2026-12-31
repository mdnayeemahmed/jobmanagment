// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduler_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SchedulerEvent {

 JobApplication get application;
/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchedulerEventCopyWith<SchedulerEvent> get copyWith => _$SchedulerEventCopyWithImpl<SchedulerEvent>(this as SchedulerEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SchedulerEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchedulerEvent&&(identical(other.application, _this.application) || other.application == _this.application));
}


@override
int get hashCode {
  final _this = this as SchedulerEvent;
  return Object.hash(runtimeType,_this.application);
}

@override
String toString() {
  final _this = this as SchedulerEvent;
  return 'SchedulerEvent(application: ${_this.application})';
}


}

/// @nodoc
abstract mixin class $SchedulerEventCopyWith<$Res>  {
  factory $SchedulerEventCopyWith(SchedulerEvent value, $Res Function(SchedulerEvent) _then) = _$SchedulerEventCopyWithImpl;
@useResult
$Res call({
 JobApplication application
});




}
/// @nodoc
class _$SchedulerEventCopyWithImpl<$Res>
    implements $SchedulerEventCopyWith<$Res> {
  _$SchedulerEventCopyWithImpl(this._self, this._then);

  final SchedulerEvent _self;
  final $Res Function(SchedulerEvent) _then;

/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? application = null,}) {
  return _then(_self.copyWith(
application: null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication,
  ));
}

}


/// Adds pattern-matching-related methods to [SchedulerEvent].
extension SchedulerEventPatterns on SchedulerEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SchedulerScheduleRequested value)?  scheduleRequested,TResult Function( SchedulerCancelRequested value)?  cancelRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SchedulerScheduleRequested() when scheduleRequested != null:
return scheduleRequested(_that);case SchedulerCancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SchedulerScheduleRequested value)  scheduleRequested,required TResult Function( SchedulerCancelRequested value)  cancelRequested,}){
final _that = this;
switch (_that) {
case SchedulerScheduleRequested():
return scheduleRequested(_that);case SchedulerCancelRequested():
return cancelRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SchedulerScheduleRequested value)?  scheduleRequested,TResult? Function( SchedulerCancelRequested value)?  cancelRequested,}){
final _that = this;
switch (_that) {
case SchedulerScheduleRequested() when scheduleRequested != null:
return scheduleRequested(_that);case SchedulerCancelRequested() when cancelRequested != null:
return cancelRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( JobApplication application,  Interview interview)?  scheduleRequested,TResult Function( JobApplication application)?  cancelRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SchedulerScheduleRequested() when scheduleRequested != null:
return scheduleRequested(_that.application,_that.interview);case SchedulerCancelRequested() when cancelRequested != null:
return cancelRequested(_that.application);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( JobApplication application,  Interview interview)  scheduleRequested,required TResult Function( JobApplication application)  cancelRequested,}) {final _that = this;
switch (_that) {
case SchedulerScheduleRequested():
return scheduleRequested(_that.application,_that.interview);case SchedulerCancelRequested():
return cancelRequested(_that.application);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( JobApplication application,  Interview interview)?  scheduleRequested,TResult? Function( JobApplication application)?  cancelRequested,}) {final _that = this;
switch (_that) {
case SchedulerScheduleRequested() when scheduleRequested != null:
return scheduleRequested(_that.application,_that.interview);case SchedulerCancelRequested() when cancelRequested != null:
return cancelRequested(_that.application);case _:
  return null;

}
}

}

/// @nodoc


class SchedulerScheduleRequested implements SchedulerEvent {
  const SchedulerScheduleRequested(this.application, this.interview);
  

@override final  JobApplication application;
 final  Interview interview;

/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchedulerScheduleRequestedCopyWith<SchedulerScheduleRequested> get copyWith => _$SchedulerScheduleRequestedCopyWithImpl<SchedulerScheduleRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SchedulerScheduleRequested&&(identical(other.application, application) || other.application == application)&&(identical(other.interview, interview) || other.interview == interview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application,interview);
}

@override
String toString() {
    return 'SchedulerEvent.scheduleRequested(application: $application, interview: $interview)';
}


}

/// @nodoc
abstract mixin class $SchedulerScheduleRequestedCopyWith<$Res> implements $SchedulerEventCopyWith<$Res> {
  factory $SchedulerScheduleRequestedCopyWith(SchedulerScheduleRequested value, $Res Function(SchedulerScheduleRequested) _then) = _$SchedulerScheduleRequestedCopyWithImpl;
@override @useResult
$Res call({
 JobApplication application, Interview interview
});




}
/// @nodoc
class _$SchedulerScheduleRequestedCopyWithImpl<$Res>
    implements $SchedulerScheduleRequestedCopyWith<$Res> {
  _$SchedulerScheduleRequestedCopyWithImpl(this._self, this._then);

  final SchedulerScheduleRequested _self;
  final $Res Function(SchedulerScheduleRequested) _then;

/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,Object? interview = null,}) {
  return _then(SchedulerScheduleRequested(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication,null == interview ? _self.interview : interview // ignore: cast_nullable_to_non_nullable
as Interview,
  ));
}


}

/// @nodoc


class SchedulerCancelRequested implements SchedulerEvent {
  const SchedulerCancelRequested(this.application);
  

@override final  JobApplication application;

/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchedulerCancelRequestedCopyWith<SchedulerCancelRequested> get copyWith => _$SchedulerCancelRequestedCopyWithImpl<SchedulerCancelRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SchedulerCancelRequested&&(identical(other.application, application) || other.application == application));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application);
}

@override
String toString() {
    return 'SchedulerEvent.cancelRequested(application: $application)';
}


}

/// @nodoc
abstract mixin class $SchedulerCancelRequestedCopyWith<$Res> implements $SchedulerEventCopyWith<$Res> {
  factory $SchedulerCancelRequestedCopyWith(SchedulerCancelRequested value, $Res Function(SchedulerCancelRequested) _then) = _$SchedulerCancelRequestedCopyWithImpl;
@override @useResult
$Res call({
 JobApplication application
});




}
/// @nodoc
class _$SchedulerCancelRequestedCopyWithImpl<$Res>
    implements $SchedulerCancelRequestedCopyWith<$Res> {
  _$SchedulerCancelRequestedCopyWithImpl(this._self, this._then);

  final SchedulerCancelRequested _self;
  final $Res Function(SchedulerCancelRequested) _then;

/// Create a copy of SchedulerEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? application = null,}) {
  return _then(SchedulerCancelRequested(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication,
  ));
}


}

/// @nodoc
mixin _$SchedulerState {

 ViewStatus get status; Failure? get failure;
/// Create a copy of SchedulerState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SchedulerStateCopyWith<SchedulerState> get copyWith => _$SchedulerStateCopyWithImpl<SchedulerState>(this as SchedulerState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SchedulerState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SchedulerState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as SchedulerState;
  return Object.hash(runtimeType,_this.status,_this.failure);
}

@override
String toString() {
  final _this = this as SchedulerState;
  return 'SchedulerState(status: ${_this.status}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $SchedulerStateCopyWith<$Res>  {
  factory $SchedulerStateCopyWith(SchedulerState value, $Res Function(SchedulerState) _then) = _$SchedulerStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, Failure? failure
});




}
/// @nodoc
class _$SchedulerStateCopyWithImpl<$Res>
    implements $SchedulerStateCopyWith<$Res> {
  _$SchedulerStateCopyWithImpl(this._self, this._then);

  final SchedulerState _self;
  final $Res Function(SchedulerState) _then;

/// Create a copy of SchedulerState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? failure = freezed,}) {
  return _then(SchedulerState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [SchedulerState].
extension SchedulerStatePatterns on SchedulerState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SchedulerState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SchedulerState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SchedulerState value)  $default,){
final _that = this;
switch (_that) {
case _SchedulerState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SchedulerState value)?  $default,){
final _that = this;
switch (_that) {
case _SchedulerState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SchedulerState() when $default != null:
return $default(_that.status,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _SchedulerState():
return $default(_that.status,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _SchedulerState() when $default != null:
return $default(_that.status,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _SchedulerState implements SchedulerState {
  const _SchedulerState({this.status = ViewStatus.initial, this.failure});
  

@override@JsonKey() final  ViewStatus status;
@override final  Failure? failure;

/// Create a copy of SchedulerState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SchedulerStateCopyWith<_SchedulerState> get copyWith => __$SchedulerStateCopyWithImpl<_SchedulerState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SchedulerState&&(identical(other.status, status) || other.status == status)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,failure);
}

@override
String toString() {
    return 'SchedulerState(status: $status, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$SchedulerStateCopyWith<$Res> implements $SchedulerStateCopyWith<$Res> {
  factory _$SchedulerStateCopyWith(_SchedulerState value, $Res Function(_SchedulerState) _then) = __$SchedulerStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, Failure? failure
});




}
/// @nodoc
class __$SchedulerStateCopyWithImpl<$Res>
    implements _$SchedulerStateCopyWith<$Res> {
  __$SchedulerStateCopyWithImpl(this._self, this._then);

  final _SchedulerState _self;
  final $Res Function(_SchedulerState) _then;

/// Create a copy of SchedulerState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? failure = freezed,}) {
  return _then(_SchedulerState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
