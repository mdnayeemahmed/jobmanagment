// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationDetailState {

 ViewStatus get status; JobApplication? get application; Interview? get interview; Failure? get failure;
/// Create a copy of ApplicationDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationDetailStateCopyWith<ApplicationDetailState> get copyWith => _$ApplicationDetailStateCopyWithImpl<ApplicationDetailState>(this as ApplicationDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplicationDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationDetailState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.application, _this.application) || other.application == _this.application)&&(identical(other.interview, _this.interview) || other.interview == _this.interview)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as ApplicationDetailState;
  return Object.hash(runtimeType,_this.status,_this.application,_this.interview,_this.failure);
}

@override
String toString() {
  final _this = this as ApplicationDetailState;
  return 'ApplicationDetailState(status: ${_this.status}, application: ${_this.application}, interview: ${_this.interview}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $ApplicationDetailStateCopyWith<$Res>  {
  factory $ApplicationDetailStateCopyWith(ApplicationDetailState value, $Res Function(ApplicationDetailState) _then) = _$ApplicationDetailStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, JobApplication? application, Interview? interview, Failure? failure
});




}
/// @nodoc
class _$ApplicationDetailStateCopyWithImpl<$Res>
    implements $ApplicationDetailStateCopyWith<$Res> {
  _$ApplicationDetailStateCopyWithImpl(this._self, this._then);

  final ApplicationDetailState _self;
  final $Res Function(ApplicationDetailState) _then;

/// Create a copy of ApplicationDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? application = freezed,Object? interview = freezed,Object? failure = freezed,}) {
  return _then(ApplicationDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,application: freezed == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication?,interview: freezed == interview ? _self.interview : interview // ignore: cast_nullable_to_non_nullable
as Interview?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationDetailState].
extension ApplicationDetailStatePatterns on ApplicationDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationDetailState value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  JobApplication? application,  Interview? interview,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationDetailState() when $default != null:
return $default(_that.status,_that.application,_that.interview,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  JobApplication? application,  Interview? interview,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _ApplicationDetailState():
return $default(_that.status,_that.application,_that.interview,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  JobApplication? application,  Interview? interview,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationDetailState() when $default != null:
return $default(_that.status,_that.application,_that.interview,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ApplicationDetailState implements ApplicationDetailState {
  const _ApplicationDetailState({this.status = ViewStatus.initial, this.application, this.interview, this.failure});
  

@override@JsonKey() final  ViewStatus status;
@override final  JobApplication? application;
@override final  Interview? interview;
@override final  Failure? failure;

/// Create a copy of ApplicationDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationDetailStateCopyWith<_ApplicationDetailState> get copyWith => __$ApplicationDetailStateCopyWithImpl<_ApplicationDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.application, application) || other.application == application)&&(identical(other.interview, interview) || other.interview == interview)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,application,interview,failure);
}

@override
String toString() {
    return 'ApplicationDetailState(status: $status, application: $application, interview: $interview, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ApplicationDetailStateCopyWith<$Res> implements $ApplicationDetailStateCopyWith<$Res> {
  factory _$ApplicationDetailStateCopyWith(_ApplicationDetailState value, $Res Function(_ApplicationDetailState) _then) = __$ApplicationDetailStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, JobApplication? application, Interview? interview, Failure? failure
});




}
/// @nodoc
class __$ApplicationDetailStateCopyWithImpl<$Res>
    implements _$ApplicationDetailStateCopyWith<$Res> {
  __$ApplicationDetailStateCopyWithImpl(this._self, this._then);

  final _ApplicationDetailState _self;
  final $Res Function(_ApplicationDetailState) _then;

/// Create a copy of ApplicationDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? application = freezed,Object? interview = freezed,Object? failure = freezed,}) {
  return _then(_ApplicationDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,application: freezed == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication?,interview: freezed == interview ? _self.interview : interview // ignore: cast_nullable_to_non_nullable
as Interview?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
