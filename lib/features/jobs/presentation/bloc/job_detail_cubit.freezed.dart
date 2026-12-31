// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_detail_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobDetailState {

 ViewStatus get status; Job? get job; bool get hasApplied; Failure? get failure;
/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobDetailStateCopyWith<JobDetailState> get copyWith => _$JobDetailStateCopyWithImpl<JobDetailState>(this as JobDetailState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobDetailState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobDetailState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.job, _this.job) || other.job == _this.job)&&(identical(other.hasApplied, _this.hasApplied) || other.hasApplied == _this.hasApplied)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as JobDetailState;
  return Object.hash(runtimeType,_this.status,_this.job,_this.hasApplied,_this.failure);
}

@override
String toString() {
  final _this = this as JobDetailState;
  return 'JobDetailState(status: ${_this.status}, job: ${_this.job}, hasApplied: ${_this.hasApplied}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $JobDetailStateCopyWith<$Res>  {
  factory $JobDetailStateCopyWith(JobDetailState value, $Res Function(JobDetailState) _then) = _$JobDetailStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, Job? job, bool hasApplied, Failure? failure
});




}
/// @nodoc
class _$JobDetailStateCopyWithImpl<$Res>
    implements $JobDetailStateCopyWith<$Res> {
  _$JobDetailStateCopyWithImpl(this._self, this._then);

  final JobDetailState _self;
  final $Res Function(JobDetailState) _then;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? job = freezed,Object? hasApplied = null,Object? failure = freezed,}) {
  return _then(JobDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,hasApplied: null == hasApplied ? _self.hasApplied : hasApplied // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [JobDetailState].
extension JobDetailStatePatterns on JobDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobDetailState value)  $default,){
final _that = this;
switch (_that) {
case _JobDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _JobDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  Job? job,  bool hasApplied,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobDetailState() when $default != null:
return $default(_that.status,_that.job,_that.hasApplied,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  Job? job,  bool hasApplied,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _JobDetailState():
return $default(_that.status,_that.job,_that.hasApplied,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  Job? job,  bool hasApplied,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _JobDetailState() when $default != null:
return $default(_that.status,_that.job,_that.hasApplied,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _JobDetailState implements JobDetailState {
  const _JobDetailState({this.status = ViewStatus.initial, this.job, this.hasApplied = false, this.failure});
  

@override@JsonKey() final  ViewStatus status;
@override final  Job? job;
@override@JsonKey() final  bool hasApplied;
@override final  Failure? failure;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobDetailStateCopyWith<_JobDetailState> get copyWith => __$JobDetailStateCopyWithImpl<_JobDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobDetailState&&(identical(other.status, status) || other.status == status)&&(identical(other.job, job) || other.job == job)&&(identical(other.hasApplied, hasApplied) || other.hasApplied == hasApplied)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,job,hasApplied,failure);
}

@override
String toString() {
    return 'JobDetailState(status: $status, job: $job, hasApplied: $hasApplied, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$JobDetailStateCopyWith<$Res> implements $JobDetailStateCopyWith<$Res> {
  factory _$JobDetailStateCopyWith(_JobDetailState value, $Res Function(_JobDetailState) _then) = __$JobDetailStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, Job? job, bool hasApplied, Failure? failure
});




}
/// @nodoc
class __$JobDetailStateCopyWithImpl<$Res>
    implements _$JobDetailStateCopyWith<$Res> {
  __$JobDetailStateCopyWithImpl(this._self, this._then);

  final _JobDetailState _self;
  final $Res Function(_JobDetailState) _then;

/// Create a copy of JobDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? job = freezed,Object? hasApplied = null,Object? failure = freezed,}) {
  return _then(_JobDetailState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,job: freezed == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job?,hasApplied: null == hasApplied ? _self.hasApplied : hasApplied // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
