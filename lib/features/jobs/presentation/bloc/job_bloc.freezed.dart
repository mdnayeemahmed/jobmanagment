// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'job_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$JobEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobEvent()';
}


}

/// @nodoc
class $JobEventCopyWith<$Res>  {
$JobEventCopyWith(JobEvent _, $Res Function(JobEvent) __);
}


/// Adds pattern-matching-related methods to [JobEvent].
extension JobEventPatterns on JobEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( JobLoadRequested value)?  loadRequested,TResult Function( JobRefreshRequested value)?  refreshRequested,TResult Function( JobNextPageRequested value)?  nextPageRequested,TResult Function( JobFilterChanged value)?  filterChanged,TResult Function( JobStatusFilterChanged value)?  statusFilterChanged,TResult Function( JobSaveRequested value)?  saveRequested,TResult Function( JobStatusChangeRequested value)?  statusChangeRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case JobLoadRequested() when loadRequested != null:
return loadRequested(_that);case JobRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case JobNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case JobFilterChanged() when filterChanged != null:
return filterChanged(_that);case JobStatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case JobSaveRequested() when saveRequested != null:
return saveRequested(_that);case JobStatusChangeRequested() when statusChangeRequested != null:
return statusChangeRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( JobLoadRequested value)  loadRequested,required TResult Function( JobRefreshRequested value)  refreshRequested,required TResult Function( JobNextPageRequested value)  nextPageRequested,required TResult Function( JobFilterChanged value)  filterChanged,required TResult Function( JobStatusFilterChanged value)  statusFilterChanged,required TResult Function( JobSaveRequested value)  saveRequested,required TResult Function( JobStatusChangeRequested value)  statusChangeRequested,}){
final _that = this;
switch (_that) {
case JobLoadRequested():
return loadRequested(_that);case JobRefreshRequested():
return refreshRequested(_that);case JobNextPageRequested():
return nextPageRequested(_that);case JobFilterChanged():
return filterChanged(_that);case JobStatusFilterChanged():
return statusFilterChanged(_that);case JobSaveRequested():
return saveRequested(_that);case JobStatusChangeRequested():
return statusChangeRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( JobLoadRequested value)?  loadRequested,TResult? Function( JobRefreshRequested value)?  refreshRequested,TResult? Function( JobNextPageRequested value)?  nextPageRequested,TResult? Function( JobFilterChanged value)?  filterChanged,TResult? Function( JobStatusFilterChanged value)?  statusFilterChanged,TResult? Function( JobSaveRequested value)?  saveRequested,TResult? Function( JobStatusChangeRequested value)?  statusChangeRequested,}){
final _that = this;
switch (_that) {
case JobLoadRequested() when loadRequested != null:
return loadRequested(_that);case JobRefreshRequested() when refreshRequested != null:
return refreshRequested(_that);case JobNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case JobFilterChanged() when filterChanged != null:
return filterChanged(_that);case JobStatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that);case JobSaveRequested() when saveRequested != null:
return saveRequested(_that);case JobStatusChangeRequested() when statusChangeRequested != null:
return statusChangeRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? adminId)?  loadRequested,TResult Function()?  refreshRequested,TResult Function()?  nextPageRequested,TResult Function( JobFilter filter)?  filterChanged,TResult Function( JobStatus? status)?  statusFilterChanged,TResult Function( Job job)?  saveRequested,TResult Function( Job job,  JobStatus status)?  statusChangeRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case JobLoadRequested() when loadRequested != null:
return loadRequested(_that.adminId);case JobRefreshRequested() when refreshRequested != null:
return refreshRequested();case JobNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case JobFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case JobStatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case JobSaveRequested() when saveRequested != null:
return saveRequested(_that.job);case JobStatusChangeRequested() when statusChangeRequested != null:
return statusChangeRequested(_that.job,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? adminId)  loadRequested,required TResult Function()  refreshRequested,required TResult Function()  nextPageRequested,required TResult Function( JobFilter filter)  filterChanged,required TResult Function( JobStatus? status)  statusFilterChanged,required TResult Function( Job job)  saveRequested,required TResult Function( Job job,  JobStatus status)  statusChangeRequested,}) {final _that = this;
switch (_that) {
case JobLoadRequested():
return loadRequested(_that.adminId);case JobRefreshRequested():
return refreshRequested();case JobNextPageRequested():
return nextPageRequested();case JobFilterChanged():
return filterChanged(_that.filter);case JobStatusFilterChanged():
return statusFilterChanged(_that.status);case JobSaveRequested():
return saveRequested(_that.job);case JobStatusChangeRequested():
return statusChangeRequested(_that.job,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? adminId)?  loadRequested,TResult? Function()?  refreshRequested,TResult? Function()?  nextPageRequested,TResult? Function( JobFilter filter)?  filterChanged,TResult? Function( JobStatus? status)?  statusFilterChanged,TResult? Function( Job job)?  saveRequested,TResult? Function( Job job,  JobStatus status)?  statusChangeRequested,}) {final _that = this;
switch (_that) {
case JobLoadRequested() when loadRequested != null:
return loadRequested(_that.adminId);case JobRefreshRequested() when refreshRequested != null:
return refreshRequested();case JobNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case JobFilterChanged() when filterChanged != null:
return filterChanged(_that.filter);case JobStatusFilterChanged() when statusFilterChanged != null:
return statusFilterChanged(_that.status);case JobSaveRequested() when saveRequested != null:
return saveRequested(_that.job);case JobStatusChangeRequested() when statusChangeRequested != null:
return statusChangeRequested(_that.job,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class JobLoadRequested implements JobEvent {
  const JobLoadRequested({this.adminId});
  

 final  String? adminId;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobLoadRequestedCopyWith<JobLoadRequested> get copyWith => _$JobLoadRequestedCopyWithImpl<JobLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobLoadRequested&&(identical(other.adminId, adminId) || other.adminId == adminId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,adminId);
}

@override
String toString() {
    return 'JobEvent.loadRequested(adminId: $adminId)';
}


}

/// @nodoc
abstract mixin class $JobLoadRequestedCopyWith<$Res> implements $JobEventCopyWith<$Res> {
  factory $JobLoadRequestedCopyWith(JobLoadRequested value, $Res Function(JobLoadRequested) _then) = _$JobLoadRequestedCopyWithImpl;
@useResult
$Res call({
 String? adminId
});




}
/// @nodoc
class _$JobLoadRequestedCopyWithImpl<$Res>
    implements $JobLoadRequestedCopyWith<$Res> {
  _$JobLoadRequestedCopyWithImpl(this._self, this._then);

  final JobLoadRequested _self;
  final $Res Function(JobLoadRequested) _then;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adminId = freezed,}) {
  return _then(JobLoadRequested(
adminId: freezed == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class JobRefreshRequested implements JobEvent {
  const JobRefreshRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobRefreshRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobEvent.refreshRequested()';
}


}




/// @nodoc


class JobNextPageRequested implements JobEvent {
  const JobNextPageRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobNextPageRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'JobEvent.nextPageRequested()';
}


}




/// @nodoc


class JobFilterChanged implements JobEvent {
  const JobFilterChanged(this.filter);
  

 final  JobFilter filter;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobFilterChangedCopyWith<JobFilterChanged> get copyWith => _$JobFilterChangedCopyWithImpl<JobFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobFilterChanged&&(identical(other.filter, filter) || other.filter == filter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,filter);
}

@override
String toString() {
    return 'JobEvent.filterChanged(filter: $filter)';
}


}

/// @nodoc
abstract mixin class $JobFilterChangedCopyWith<$Res> implements $JobEventCopyWith<$Res> {
  factory $JobFilterChangedCopyWith(JobFilterChanged value, $Res Function(JobFilterChanged) _then) = _$JobFilterChangedCopyWithImpl;
@useResult
$Res call({
 JobFilter filter
});




}
/// @nodoc
class _$JobFilterChangedCopyWithImpl<$Res>
    implements $JobFilterChangedCopyWith<$Res> {
  _$JobFilterChangedCopyWithImpl(this._self, this._then);

  final JobFilterChanged _self;
  final $Res Function(JobFilterChanged) _then;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? filter = null,}) {
  return _then(JobFilterChanged(
null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as JobFilter,
  ));
}


}

/// @nodoc


class JobStatusFilterChanged implements JobEvent {
  const JobStatusFilterChanged(this.status);
  

 final  JobStatus? status;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobStatusFilterChangedCopyWith<JobStatusFilterChanged> get copyWith => _$JobStatusFilterChangedCopyWithImpl<JobStatusFilterChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobStatusFilterChanged&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status);
}

@override
String toString() {
    return 'JobEvent.statusFilterChanged(status: $status)';
}


}

/// @nodoc
abstract mixin class $JobStatusFilterChangedCopyWith<$Res> implements $JobEventCopyWith<$Res> {
  factory $JobStatusFilterChangedCopyWith(JobStatusFilterChanged value, $Res Function(JobStatusFilterChanged) _then) = _$JobStatusFilterChangedCopyWithImpl;
@useResult
$Res call({
 JobStatus? status
});




}
/// @nodoc
class _$JobStatusFilterChangedCopyWithImpl<$Res>
    implements $JobStatusFilterChangedCopyWith<$Res> {
  _$JobStatusFilterChangedCopyWithImpl(this._self, this._then);

  final JobStatusFilterChanged _self;
  final $Res Function(JobStatusFilterChanged) _then;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? status = freezed,}) {
  return _then(JobStatusFilterChanged(
freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobStatus?,
  ));
}


}

/// @nodoc


class JobSaveRequested implements JobEvent {
  const JobSaveRequested(this.job);
  

 final  Job job;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobSaveRequestedCopyWith<JobSaveRequested> get copyWith => _$JobSaveRequestedCopyWithImpl<JobSaveRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobSaveRequested&&(identical(other.job, job) || other.job == job));
}


@override
int get hashCode {
    return Object.hash(runtimeType,job);
}

@override
String toString() {
    return 'JobEvent.saveRequested(job: $job)';
}


}

/// @nodoc
abstract mixin class $JobSaveRequestedCopyWith<$Res> implements $JobEventCopyWith<$Res> {
  factory $JobSaveRequestedCopyWith(JobSaveRequested value, $Res Function(JobSaveRequested) _then) = _$JobSaveRequestedCopyWithImpl;
@useResult
$Res call({
 Job job
});




}
/// @nodoc
class _$JobSaveRequestedCopyWithImpl<$Res>
    implements $JobSaveRequestedCopyWith<$Res> {
  _$JobSaveRequestedCopyWithImpl(this._self, this._then);

  final JobSaveRequested _self;
  final $Res Function(JobSaveRequested) _then;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? job = null,}) {
  return _then(JobSaveRequested(
null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job,
  ));
}


}

/// @nodoc


class JobStatusChangeRequested implements JobEvent {
  const JobStatusChangeRequested(this.job, this.status);
  

 final  Job job;
 final  JobStatus status;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobStatusChangeRequestedCopyWith<JobStatusChangeRequested> get copyWith => _$JobStatusChangeRequestedCopyWithImpl<JobStatusChangeRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is JobStatusChangeRequested&&(identical(other.job, job) || other.job == job)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,job,status);
}

@override
String toString() {
    return 'JobEvent.statusChangeRequested(job: $job, status: $status)';
}


}

/// @nodoc
abstract mixin class $JobStatusChangeRequestedCopyWith<$Res> implements $JobEventCopyWith<$Res> {
  factory $JobStatusChangeRequestedCopyWith(JobStatusChangeRequested value, $Res Function(JobStatusChangeRequested) _then) = _$JobStatusChangeRequestedCopyWithImpl;
@useResult
$Res call({
 Job job, JobStatus status
});




}
/// @nodoc
class _$JobStatusChangeRequestedCopyWithImpl<$Res>
    implements $JobStatusChangeRequestedCopyWith<$Res> {
  _$JobStatusChangeRequestedCopyWithImpl(this._self, this._then);

  final JobStatusChangeRequested _self;
  final $Res Function(JobStatusChangeRequested) _then;

/// Create a copy of JobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? job = null,Object? status = null,}) {
  return _then(JobStatusChangeRequested(
null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as JobStatus,
  ));
}


}

/// @nodoc
mixin _$JobState {

 ViewStatus get status; List<Job> get jobs; JobFilter get filter; JobStatus? get statusFilter; String? get adminId; Object? get cursor; bool get hasMore; bool get loadingMore; Failure? get failure;/// Outcome of the last create, edit or status change.
 ViewStatus get actionStatus; Failure? get actionFailure;
/// Create a copy of JobState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JobStateCopyWith<JobState> get copyWith => _$JobStateCopyWithImpl<JobState>(this as JobState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as JobState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JobState&&(identical(other.status, _this.status) || other.status == _this.status)&&const DeepCollectionEquality().equals(other.jobs, _this.jobs)&&(identical(other.filter, _this.filter) || other.filter == _this.filter)&&(identical(other.statusFilter, _this.statusFilter) || other.statusFilter == _this.statusFilter)&&(identical(other.adminId, _this.adminId) || other.adminId == _this.adminId)&&const DeepCollectionEquality().equals(other.cursor, _this.cursor)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.actionStatus, _this.actionStatus) || other.actionStatus == _this.actionStatus)&&(identical(other.actionFailure, _this.actionFailure) || other.actionFailure == _this.actionFailure));
}


@override
int get hashCode {
  final _this = this as JobState;
  return Object.hash(runtimeType,_this.status,const DeepCollectionEquality().hash(_this.jobs),_this.filter,_this.statusFilter,_this.adminId,const DeepCollectionEquality().hash(_this.cursor),_this.hasMore,_this.loadingMore,_this.failure,_this.actionStatus,_this.actionFailure);
}

@override
String toString() {
  final _this = this as JobState;
  return 'JobState(status: ${_this.status}, jobs: ${_this.jobs}, filter: ${_this.filter}, statusFilter: ${_this.statusFilter}, adminId: ${_this.adminId}, cursor: ${_this.cursor}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, failure: ${_this.failure}, actionStatus: ${_this.actionStatus}, actionFailure: ${_this.actionFailure})';
}


}

/// @nodoc
abstract mixin class $JobStateCopyWith<$Res>  {
  factory $JobStateCopyWith(JobState value, $Res Function(JobState) _then) = _$JobStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, List<Job> jobs, JobFilter filter, JobStatus? statusFilter, String? adminId, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus actionStatus, Failure? actionFailure
});




}
/// @nodoc
class _$JobStateCopyWithImpl<$Res>
    implements $JobStateCopyWith<$Res> {
  _$JobStateCopyWithImpl(this._self, this._then);

  final JobState _self;
  final $Res Function(JobState) _then;

/// Create a copy of JobState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? jobs = null,Object? filter = null,Object? statusFilter = freezed,Object? adminId = freezed,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? actionStatus = null,Object? actionFailure = freezed,}) {
  return _then(JobState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,jobs: null == jobs ? _self.jobs : jobs // ignore: cast_nullable_to_non_nullable
as List<Job>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as JobFilter,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as JobStatus?,adminId: freezed == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String?,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [JobState].
extension JobStatePatterns on JobState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _JobState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _JobState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _JobState value)  $default,){
final _that = this;
switch (_that) {
case _JobState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _JobState value)?  $default,){
final _that = this;
switch (_that) {
case _JobState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  List<Job> jobs,  JobFilter filter,  JobStatus? statusFilter,  String? adminId,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _JobState() when $default != null:
return $default(_that.status,_that.jobs,_that.filter,_that.statusFilter,_that.adminId,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  List<Job> jobs,  JobFilter filter,  JobStatus? statusFilter,  String? adminId,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)  $default,) {final _that = this;
switch (_that) {
case _JobState():
return $default(_that.status,_that.jobs,_that.filter,_that.statusFilter,_that.adminId,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  List<Job> jobs,  JobFilter filter,  JobStatus? statusFilter,  String? adminId,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)?  $default,) {final _that = this;
switch (_that) {
case _JobState() when $default != null:
return $default(_that.status,_that.jobs,_that.filter,_that.statusFilter,_that.adminId,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
  return null;

}
}

}

/// @nodoc


class _JobState implements JobState {
  const _JobState({this.status = ViewStatus.initial,  List<Job> jobs = const <Job>[], this.filter = const JobFilter(), this.statusFilter, this.adminId, this.cursor, this.hasMore = false, this.loadingMore = false, this.failure, this.actionStatus = ViewStatus.initial, this.actionFailure}): _jobs = jobs;
  

@override@JsonKey() final  ViewStatus status;
 final  List<Job> _jobs;
@override@JsonKey() List<Job> get jobs {
  if (_jobs is EqualUnmodifiableListView) return _jobs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_jobs);
}

@override@JsonKey() final  JobFilter filter;
@override final  JobStatus? statusFilter;
@override final  String? adminId;
@override final  Object? cursor;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
@override final  Failure? failure;
/// Outcome of the last create, edit or status change.
@override@JsonKey() final  ViewStatus actionStatus;
@override final  Failure? actionFailure;

/// Create a copy of JobState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$JobStateCopyWith<_JobState> get copyWith => __$JobStateCopyWithImpl<_JobState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _JobState&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.jobs, _jobs)&&(identical(other.filter, filter) || other.filter == filter)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&(identical(other.adminId, adminId) || other.adminId == adminId)&&const DeepCollectionEquality().equals(other.cursor, cursor)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,const DeepCollectionEquality().hash(_jobs),filter,statusFilter,adminId,const DeepCollectionEquality().hash(cursor),hasMore,loadingMore,failure,actionStatus,actionFailure);
}

@override
String toString() {
    return 'JobState(status: $status, jobs: $jobs, filter: $filter, statusFilter: $statusFilter, adminId: $adminId, cursor: $cursor, hasMore: $hasMore, loadingMore: $loadingMore, failure: $failure, actionStatus: $actionStatus, actionFailure: $actionFailure)';
}


}

/// @nodoc
abstract mixin class _$JobStateCopyWith<$Res> implements $JobStateCopyWith<$Res> {
  factory _$JobStateCopyWith(_JobState value, $Res Function(_JobState) _then) = __$JobStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, List<Job> jobs, JobFilter filter, JobStatus? statusFilter, String? adminId, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus actionStatus, Failure? actionFailure
});




}
/// @nodoc
class __$JobStateCopyWithImpl<$Res>
    implements _$JobStateCopyWith<$Res> {
  __$JobStateCopyWithImpl(this._self, this._then);

  final _JobState _self;
  final $Res Function(_JobState) _then;

/// Create a copy of JobState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? jobs = null,Object? filter = null,Object? statusFilter = freezed,Object? adminId = freezed,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? actionStatus = null,Object? actionFailure = freezed,}) {
  return _then(_JobState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,jobs: null == jobs ? _self._jobs : jobs // ignore: cast_nullable_to_non_nullable
as List<Job>,filter: null == filter ? _self.filter : filter // ignore: cast_nullable_to_non_nullable
as JobFilter,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as JobStatus?,adminId: freezed == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String?,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
