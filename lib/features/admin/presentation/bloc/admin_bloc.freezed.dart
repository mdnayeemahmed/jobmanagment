// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AdminEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminEvent()';
}


}

/// @nodoc
class $AdminEventCopyWith<$Res>  {
$AdminEventCopyWith(AdminEvent _, $Res Function(AdminEvent) __);
}


/// Adds pattern-matching-related methods to [AdminEvent].
extension AdminEventPatterns on AdminEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( AdminDashboardRequested value)?  dashboardRequested,TResult Function( AdminApplicantsRequested value)?  applicantsRequested,TResult Function( AdminNextApplicantsRequested value)?  nextApplicantsRequested,TResult Function( AdminStatusUpdateRequested value)?  statusUpdateRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case AdminDashboardRequested() when dashboardRequested != null:
return dashboardRequested(_that);case AdminApplicantsRequested() when applicantsRequested != null:
return applicantsRequested(_that);case AdminNextApplicantsRequested() when nextApplicantsRequested != null:
return nextApplicantsRequested(_that);case AdminStatusUpdateRequested() when statusUpdateRequested != null:
return statusUpdateRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( AdminDashboardRequested value)  dashboardRequested,required TResult Function( AdminApplicantsRequested value)  applicantsRequested,required TResult Function( AdminNextApplicantsRequested value)  nextApplicantsRequested,required TResult Function( AdminStatusUpdateRequested value)  statusUpdateRequested,}){
final _that = this;
switch (_that) {
case AdminDashboardRequested():
return dashboardRequested(_that);case AdminApplicantsRequested():
return applicantsRequested(_that);case AdminNextApplicantsRequested():
return nextApplicantsRequested(_that);case AdminStatusUpdateRequested():
return statusUpdateRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( AdminDashboardRequested value)?  dashboardRequested,TResult? Function( AdminApplicantsRequested value)?  applicantsRequested,TResult? Function( AdminNextApplicantsRequested value)?  nextApplicantsRequested,TResult? Function( AdminStatusUpdateRequested value)?  statusUpdateRequested,}){
final _that = this;
switch (_that) {
case AdminDashboardRequested() when dashboardRequested != null:
return dashboardRequested(_that);case AdminApplicantsRequested() when applicantsRequested != null:
return applicantsRequested(_that);case AdminNextApplicantsRequested() when nextApplicantsRequested != null:
return nextApplicantsRequested(_that);case AdminStatusUpdateRequested() when statusUpdateRequested != null:
return statusUpdateRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String adminId)?  dashboardRequested,TResult Function( String adminId,  String? jobId,  ApplicationStatus? status)?  applicantsRequested,TResult Function()?  nextApplicantsRequested,TResult Function( JobApplication application,  ApplicationStatus status)?  statusUpdateRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case AdminDashboardRequested() when dashboardRequested != null:
return dashboardRequested(_that.adminId);case AdminApplicantsRequested() when applicantsRequested != null:
return applicantsRequested(_that.adminId,_that.jobId,_that.status);case AdminNextApplicantsRequested() when nextApplicantsRequested != null:
return nextApplicantsRequested();case AdminStatusUpdateRequested() when statusUpdateRequested != null:
return statusUpdateRequested(_that.application,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String adminId)  dashboardRequested,required TResult Function( String adminId,  String? jobId,  ApplicationStatus? status)  applicantsRequested,required TResult Function()  nextApplicantsRequested,required TResult Function( JobApplication application,  ApplicationStatus status)  statusUpdateRequested,}) {final _that = this;
switch (_that) {
case AdminDashboardRequested():
return dashboardRequested(_that.adminId);case AdminApplicantsRequested():
return applicantsRequested(_that.adminId,_that.jobId,_that.status);case AdminNextApplicantsRequested():
return nextApplicantsRequested();case AdminStatusUpdateRequested():
return statusUpdateRequested(_that.application,_that.status);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String adminId)?  dashboardRequested,TResult? Function( String adminId,  String? jobId,  ApplicationStatus? status)?  applicantsRequested,TResult? Function()?  nextApplicantsRequested,TResult? Function( JobApplication application,  ApplicationStatus status)?  statusUpdateRequested,}) {final _that = this;
switch (_that) {
case AdminDashboardRequested() when dashboardRequested != null:
return dashboardRequested(_that.adminId);case AdminApplicantsRequested() when applicantsRequested != null:
return applicantsRequested(_that.adminId,_that.jobId,_that.status);case AdminNextApplicantsRequested() when nextApplicantsRequested != null:
return nextApplicantsRequested();case AdminStatusUpdateRequested() when statusUpdateRequested != null:
return statusUpdateRequested(_that.application,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class AdminDashboardRequested implements AdminEvent {
  const AdminDashboardRequested(this.adminId);
  

 final  String adminId;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminDashboardRequestedCopyWith<AdminDashboardRequested> get copyWith => _$AdminDashboardRequestedCopyWithImpl<AdminDashboardRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminDashboardRequested&&(identical(other.adminId, adminId) || other.adminId == adminId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,adminId);
}

@override
String toString() {
    return 'AdminEvent.dashboardRequested(adminId: $adminId)';
}


}

/// @nodoc
abstract mixin class $AdminDashboardRequestedCopyWith<$Res> implements $AdminEventCopyWith<$Res> {
  factory $AdminDashboardRequestedCopyWith(AdminDashboardRequested value, $Res Function(AdminDashboardRequested) _then) = _$AdminDashboardRequestedCopyWithImpl;
@useResult
$Res call({
 String adminId
});




}
/// @nodoc
class _$AdminDashboardRequestedCopyWithImpl<$Res>
    implements $AdminDashboardRequestedCopyWith<$Res> {
  _$AdminDashboardRequestedCopyWithImpl(this._self, this._then);

  final AdminDashboardRequested _self;
  final $Res Function(AdminDashboardRequested) _then;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adminId = null,}) {
  return _then(AdminDashboardRequested(
null == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class AdminApplicantsRequested implements AdminEvent {
  const AdminApplicantsRequested(this.adminId, {this.jobId, this.status});
  

 final  String adminId;
 final  String? jobId;
 final  ApplicationStatus? status;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminApplicantsRequestedCopyWith<AdminApplicantsRequested> get copyWith => _$AdminApplicantsRequestedCopyWithImpl<AdminApplicantsRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminApplicantsRequested&&(identical(other.adminId, adminId) || other.adminId == adminId)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,adminId,jobId,status);
}

@override
String toString() {
    return 'AdminEvent.applicantsRequested(adminId: $adminId, jobId: $jobId, status: $status)';
}


}

/// @nodoc
abstract mixin class $AdminApplicantsRequestedCopyWith<$Res> implements $AdminEventCopyWith<$Res> {
  factory $AdminApplicantsRequestedCopyWith(AdminApplicantsRequested value, $Res Function(AdminApplicantsRequested) _then) = _$AdminApplicantsRequestedCopyWithImpl;
@useResult
$Res call({
 String adminId, String? jobId, ApplicationStatus? status
});




}
/// @nodoc
class _$AdminApplicantsRequestedCopyWithImpl<$Res>
    implements $AdminApplicantsRequestedCopyWith<$Res> {
  _$AdminApplicantsRequestedCopyWithImpl(this._self, this._then);

  final AdminApplicantsRequested _self;
  final $Res Function(AdminApplicantsRequested) _then;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? adminId = null,Object? jobId = freezed,Object? status = freezed,}) {
  return _then(AdminApplicantsRequested(
null == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,status: freezed == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationStatus?,
  ));
}


}

/// @nodoc


class AdminNextApplicantsRequested implements AdminEvent {
  const AdminNextApplicantsRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminNextApplicantsRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'AdminEvent.nextApplicantsRequested()';
}


}




/// @nodoc


class AdminStatusUpdateRequested implements AdminEvent {
  const AdminStatusUpdateRequested(this.application, this.status);
  

 final  JobApplication application;
 final  ApplicationStatus status;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminStatusUpdateRequestedCopyWith<AdminStatusUpdateRequested> get copyWith => _$AdminStatusUpdateRequestedCopyWithImpl<AdminStatusUpdateRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminStatusUpdateRequested&&(identical(other.application, application) || other.application == application)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode {
    return Object.hash(runtimeType,application,status);
}

@override
String toString() {
    return 'AdminEvent.statusUpdateRequested(application: $application, status: $status)';
}


}

/// @nodoc
abstract mixin class $AdminStatusUpdateRequestedCopyWith<$Res> implements $AdminEventCopyWith<$Res> {
  factory $AdminStatusUpdateRequestedCopyWith(AdminStatusUpdateRequested value, $Res Function(AdminStatusUpdateRequested) _then) = _$AdminStatusUpdateRequestedCopyWithImpl;
@useResult
$Res call({
 JobApplication application, ApplicationStatus status
});




}
/// @nodoc
class _$AdminStatusUpdateRequestedCopyWithImpl<$Res>
    implements $AdminStatusUpdateRequestedCopyWith<$Res> {
  _$AdminStatusUpdateRequestedCopyWithImpl(this._self, this._then);

  final AdminStatusUpdateRequested _self;
  final $Res Function(AdminStatusUpdateRequested) _then;

/// Create a copy of AdminEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? application = null,Object? status = null,}) {
  return _then(AdminStatusUpdateRequested(
null == application ? _self.application : application // ignore: cast_nullable_to_non_nullable
as JobApplication,null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApplicationStatus,
  ));
}


}

/// @nodoc
mixin _$AdminState {

 ViewStatus get dashboardStatus; DashboardStats? get stats; Failure? get dashboardFailure; ViewStatus get status; String? get adminId; String? get jobId; ApplicationStatus? get statusFilter; List<JobApplication> get applicants; Object? get cursor; bool get hasMore; bool get loadingMore; Failure? get failure;/// Outcome of the last status update.
 ViewStatus get actionStatus; Failure? get actionFailure;
/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdminStateCopyWith<AdminState> get copyWith => _$AdminStateCopyWithImpl<AdminState>(this as AdminState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AdminState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AdminState&&(identical(other.dashboardStatus, _this.dashboardStatus) || other.dashboardStatus == _this.dashboardStatus)&&(identical(other.stats, _this.stats) || other.stats == _this.stats)&&(identical(other.dashboardFailure, _this.dashboardFailure) || other.dashboardFailure == _this.dashboardFailure)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.adminId, _this.adminId) || other.adminId == _this.adminId)&&(identical(other.jobId, _this.jobId) || other.jobId == _this.jobId)&&(identical(other.statusFilter, _this.statusFilter) || other.statusFilter == _this.statusFilter)&&const DeepCollectionEquality().equals(other.applicants, _this.applicants)&&const DeepCollectionEquality().equals(other.cursor, _this.cursor)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.actionStatus, _this.actionStatus) || other.actionStatus == _this.actionStatus)&&(identical(other.actionFailure, _this.actionFailure) || other.actionFailure == _this.actionFailure));
}


@override
int get hashCode {
  final _this = this as AdminState;
  return Object.hash(runtimeType,_this.dashboardStatus,_this.stats,_this.dashboardFailure,_this.status,_this.adminId,_this.jobId,_this.statusFilter,const DeepCollectionEquality().hash(_this.applicants),const DeepCollectionEquality().hash(_this.cursor),_this.hasMore,_this.loadingMore,_this.failure,_this.actionStatus,_this.actionFailure);
}

@override
String toString() {
  final _this = this as AdminState;
  return 'AdminState(dashboardStatus: ${_this.dashboardStatus}, stats: ${_this.stats}, dashboardFailure: ${_this.dashboardFailure}, status: ${_this.status}, adminId: ${_this.adminId}, jobId: ${_this.jobId}, statusFilter: ${_this.statusFilter}, applicants: ${_this.applicants}, cursor: ${_this.cursor}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, failure: ${_this.failure}, actionStatus: ${_this.actionStatus}, actionFailure: ${_this.actionFailure})';
}


}

/// @nodoc
abstract mixin class $AdminStateCopyWith<$Res>  {
  factory $AdminStateCopyWith(AdminState value, $Res Function(AdminState) _then) = _$AdminStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus dashboardStatus, DashboardStats? stats, Failure? dashboardFailure, ViewStatus status, String? adminId, String? jobId, ApplicationStatus? statusFilter, List<JobApplication> applicants, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus actionStatus, Failure? actionFailure
});




}
/// @nodoc
class _$AdminStateCopyWithImpl<$Res>
    implements $AdminStateCopyWith<$Res> {
  _$AdminStateCopyWithImpl(this._self, this._then);

  final AdminState _self;
  final $Res Function(AdminState) _then;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? dashboardStatus = null,Object? stats = freezed,Object? dashboardFailure = freezed,Object? status = null,Object? adminId = freezed,Object? jobId = freezed,Object? statusFilter = freezed,Object? applicants = null,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? actionStatus = null,Object? actionFailure = freezed,}) {
  return _then(AdminState(
dashboardStatus: null == dashboardStatus ? _self.dashboardStatus : dashboardStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as DashboardStats?,dashboardFailure: freezed == dashboardFailure ? _self.dashboardFailure : dashboardFailure // ignore: cast_nullable_to_non_nullable
as Failure?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,adminId: freezed == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as ApplicationStatus?,applicants: null == applicants ? _self.applicants : applicants // ignore: cast_nullable_to_non_nullable
as List<JobApplication>,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [AdminState].
extension AdminStatePatterns on AdminState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AdminState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AdminState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AdminState value)  $default,){
final _that = this;
switch (_that) {
case _AdminState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AdminState value)?  $default,){
final _that = this;
switch (_that) {
case _AdminState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus dashboardStatus,  DashboardStats? stats,  Failure? dashboardFailure,  ViewStatus status,  String? adminId,  String? jobId,  ApplicationStatus? statusFilter,  List<JobApplication> applicants,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AdminState() when $default != null:
return $default(_that.dashboardStatus,_that.stats,_that.dashboardFailure,_that.status,_that.adminId,_that.jobId,_that.statusFilter,_that.applicants,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus dashboardStatus,  DashboardStats? stats,  Failure? dashboardFailure,  ViewStatus status,  String? adminId,  String? jobId,  ApplicationStatus? statusFilter,  List<JobApplication> applicants,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)  $default,) {final _that = this;
switch (_that) {
case _AdminState():
return $default(_that.dashboardStatus,_that.stats,_that.dashboardFailure,_that.status,_that.adminId,_that.jobId,_that.statusFilter,_that.applicants,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus dashboardStatus,  DashboardStats? stats,  Failure? dashboardFailure,  ViewStatus status,  String? adminId,  String? jobId,  ApplicationStatus? statusFilter,  List<JobApplication> applicants,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus actionStatus,  Failure? actionFailure)?  $default,) {final _that = this;
switch (_that) {
case _AdminState() when $default != null:
return $default(_that.dashboardStatus,_that.stats,_that.dashboardFailure,_that.status,_that.adminId,_that.jobId,_that.statusFilter,_that.applicants,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.actionStatus,_that.actionFailure);case _:
  return null;

}
}

}

/// @nodoc


class _AdminState implements AdminState {
  const _AdminState({this.dashboardStatus = ViewStatus.initial, this.stats, this.dashboardFailure, this.status = ViewStatus.initial, this.adminId, this.jobId, this.statusFilter,  List<JobApplication> applicants = const <JobApplication>[], this.cursor, this.hasMore = false, this.loadingMore = false, this.failure, this.actionStatus = ViewStatus.initial, this.actionFailure}): _applicants = applicants;
  

@override@JsonKey() final  ViewStatus dashboardStatus;
@override final  DashboardStats? stats;
@override final  Failure? dashboardFailure;
@override@JsonKey() final  ViewStatus status;
@override final  String? adminId;
@override final  String? jobId;
@override final  ApplicationStatus? statusFilter;
 final  List<JobApplication> _applicants;
@override@JsonKey() List<JobApplication> get applicants {
  if (_applicants is EqualUnmodifiableListView) return _applicants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_applicants);
}

@override final  Object? cursor;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
@override final  Failure? failure;
/// Outcome of the last status update.
@override@JsonKey() final  ViewStatus actionStatus;
@override final  Failure? actionFailure;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AdminStateCopyWith<_AdminState> get copyWith => __$AdminStateCopyWithImpl<_AdminState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AdminState&&(identical(other.dashboardStatus, dashboardStatus) || other.dashboardStatus == dashboardStatus)&&(identical(other.stats, stats) || other.stats == stats)&&(identical(other.dashboardFailure, dashboardFailure) || other.dashboardFailure == dashboardFailure)&&(identical(other.status, status) || other.status == status)&&(identical(other.adminId, adminId) || other.adminId == adminId)&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.statusFilter, statusFilter) || other.statusFilter == statusFilter)&&const DeepCollectionEquality().equals(other.applicants, _applicants)&&const DeepCollectionEquality().equals(other.cursor, cursor)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.actionStatus, actionStatus) || other.actionStatus == actionStatus)&&(identical(other.actionFailure, actionFailure) || other.actionFailure == actionFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,dashboardStatus,stats,dashboardFailure,status,adminId,jobId,statusFilter,const DeepCollectionEquality().hash(_applicants),const DeepCollectionEquality().hash(cursor),hasMore,loadingMore,failure,actionStatus,actionFailure);
}

@override
String toString() {
    return 'AdminState(dashboardStatus: $dashboardStatus, stats: $stats, dashboardFailure: $dashboardFailure, status: $status, adminId: $adminId, jobId: $jobId, statusFilter: $statusFilter, applicants: $applicants, cursor: $cursor, hasMore: $hasMore, loadingMore: $loadingMore, failure: $failure, actionStatus: $actionStatus, actionFailure: $actionFailure)';
}


}

/// @nodoc
abstract mixin class _$AdminStateCopyWith<$Res> implements $AdminStateCopyWith<$Res> {
  factory _$AdminStateCopyWith(_AdminState value, $Res Function(_AdminState) _then) = __$AdminStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus dashboardStatus, DashboardStats? stats, Failure? dashboardFailure, ViewStatus status, String? adminId, String? jobId, ApplicationStatus? statusFilter, List<JobApplication> applicants, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus actionStatus, Failure? actionFailure
});




}
/// @nodoc
class __$AdminStateCopyWithImpl<$Res>
    implements _$AdminStateCopyWith<$Res> {
  __$AdminStateCopyWithImpl(this._self, this._then);

  final _AdminState _self;
  final $Res Function(_AdminState) _then;

/// Create a copy of AdminState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? dashboardStatus = null,Object? stats = freezed,Object? dashboardFailure = freezed,Object? status = null,Object? adminId = freezed,Object? jobId = freezed,Object? statusFilter = freezed,Object? applicants = null,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? actionStatus = null,Object? actionFailure = freezed,}) {
  return _then(_AdminState(
dashboardStatus: null == dashboardStatus ? _self.dashboardStatus : dashboardStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,stats: freezed == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as DashboardStats?,dashboardFailure: freezed == dashboardFailure ? _self.dashboardFailure : dashboardFailure // ignore: cast_nullable_to_non_nullable
as Failure?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,adminId: freezed == adminId ? _self.adminId : adminId // ignore: cast_nullable_to_non_nullable
as String?,jobId: freezed == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String?,statusFilter: freezed == statusFilter ? _self.statusFilter : statusFilter // ignore: cast_nullable_to_non_nullable
as ApplicationStatus?,applicants: null == applicants ? _self._applicants : applicants // ignore: cast_nullable_to_non_nullable
as List<JobApplication>,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,actionStatus: null == actionStatus ? _self.actionStatus : actionStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,actionFailure: freezed == actionFailure ? _self.actionFailure : actionFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
