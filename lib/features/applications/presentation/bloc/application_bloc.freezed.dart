// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'application_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ApplicationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationEvent()';
}


}

/// @nodoc
class $ApplicationEventCopyWith<$Res>  {
$ApplicationEventCopyWith(ApplicationEvent _, $Res Function(ApplicationEvent) __);
}


/// Adds pattern-matching-related methods to [ApplicationEvent].
extension ApplicationEventPatterns on ApplicationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ApplicationLoadRequested value)?  loadRequested,TResult Function( ApplicationNextPageRequested value)?  nextPageRequested,TResult Function( ApplicationSubmitted value)?  submitted,TResult Function( ApplicationCleared value)?  cleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ApplicationLoadRequested() when loadRequested != null:
return loadRequested(_that);case ApplicationNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case ApplicationSubmitted() when submitted != null:
return submitted(_that);case ApplicationCleared() when cleared != null:
return cleared(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ApplicationLoadRequested value)  loadRequested,required TResult Function( ApplicationNextPageRequested value)  nextPageRequested,required TResult Function( ApplicationSubmitted value)  submitted,required TResult Function( ApplicationCleared value)  cleared,}){
final _that = this;
switch (_that) {
case ApplicationLoadRequested():
return loadRequested(_that);case ApplicationNextPageRequested():
return nextPageRequested(_that);case ApplicationSubmitted():
return submitted(_that);case ApplicationCleared():
return cleared(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ApplicationLoadRequested value)?  loadRequested,TResult? Function( ApplicationNextPageRequested value)?  nextPageRequested,TResult? Function( ApplicationSubmitted value)?  submitted,TResult? Function( ApplicationCleared value)?  cleared,}){
final _that = this;
switch (_that) {
case ApplicationLoadRequested() when loadRequested != null:
return loadRequested(_that);case ApplicationNextPageRequested() when nextPageRequested != null:
return nextPageRequested(_that);case ApplicationSubmitted() when submitted != null:
return submitted(_that);case ApplicationCleared() when cleared != null:
return cleared(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String uid)?  loadRequested,TResult Function()?  nextPageRequested,TResult Function( AppUser user,  Job job,  Cv? cv,  String coverLetter)?  submitted,TResult Function()?  cleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ApplicationLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case ApplicationNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case ApplicationSubmitted() when submitted != null:
return submitted(_that.user,_that.job,_that.cv,_that.coverLetter);case ApplicationCleared() when cleared != null:
return cleared();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String uid)  loadRequested,required TResult Function()  nextPageRequested,required TResult Function( AppUser user,  Job job,  Cv? cv,  String coverLetter)  submitted,required TResult Function()  cleared,}) {final _that = this;
switch (_that) {
case ApplicationLoadRequested():
return loadRequested(_that.uid);case ApplicationNextPageRequested():
return nextPageRequested();case ApplicationSubmitted():
return submitted(_that.user,_that.job,_that.cv,_that.coverLetter);case ApplicationCleared():
return cleared();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String uid)?  loadRequested,TResult? Function()?  nextPageRequested,TResult? Function( AppUser user,  Job job,  Cv? cv,  String coverLetter)?  submitted,TResult? Function()?  cleared,}) {final _that = this;
switch (_that) {
case ApplicationLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case ApplicationNextPageRequested() when nextPageRequested != null:
return nextPageRequested();case ApplicationSubmitted() when submitted != null:
return submitted(_that.user,_that.job,_that.cv,_that.coverLetter);case ApplicationCleared() when cleared != null:
return cleared();case _:
  return null;

}
}

}

/// @nodoc


class ApplicationLoadRequested implements ApplicationEvent {
  const ApplicationLoadRequested(this.uid);
  

 final  String uid;

/// Create a copy of ApplicationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationLoadRequestedCopyWith<ApplicationLoadRequested> get copyWith => _$ApplicationLoadRequestedCopyWithImpl<ApplicationLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationLoadRequested&&(identical(other.uid, uid) || other.uid == uid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uid);
}

@override
String toString() {
    return 'ApplicationEvent.loadRequested(uid: $uid)';
}


}

/// @nodoc
abstract mixin class $ApplicationLoadRequestedCopyWith<$Res> implements $ApplicationEventCopyWith<$Res> {
  factory $ApplicationLoadRequestedCopyWith(ApplicationLoadRequested value, $Res Function(ApplicationLoadRequested) _then) = _$ApplicationLoadRequestedCopyWithImpl;
@useResult
$Res call({
 String uid
});




}
/// @nodoc
class _$ApplicationLoadRequestedCopyWithImpl<$Res>
    implements $ApplicationLoadRequestedCopyWith<$Res> {
  _$ApplicationLoadRequestedCopyWithImpl(this._self, this._then);

  final ApplicationLoadRequested _self;
  final $Res Function(ApplicationLoadRequested) _then;

/// Create a copy of ApplicationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uid = null,}) {
  return _then(ApplicationLoadRequested(
null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ApplicationNextPageRequested implements ApplicationEvent {
  const ApplicationNextPageRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationNextPageRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationEvent.nextPageRequested()';
}


}




/// @nodoc


class ApplicationSubmitted implements ApplicationEvent {
  const ApplicationSubmitted({required this.user, required this.job, required this.cv, this.coverLetter = ''});
  

 final  AppUser user;
 final  Job job;
 final  Cv? cv;
@JsonKey() final  String coverLetter;

/// Create a copy of ApplicationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationSubmittedCopyWith<ApplicationSubmitted> get copyWith => _$ApplicationSubmittedCopyWithImpl<ApplicationSubmitted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationSubmitted&&(identical(other.user, user) || other.user == user)&&(identical(other.job, job) || other.job == job)&&(identical(other.cv, cv) || other.cv == cv)&&(identical(other.coverLetter, coverLetter) || other.coverLetter == coverLetter));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user,job,cv,coverLetter);
}

@override
String toString() {
    return 'ApplicationEvent.submitted(user: $user, job: $job, cv: $cv, coverLetter: $coverLetter)';
}


}

/// @nodoc
abstract mixin class $ApplicationSubmittedCopyWith<$Res> implements $ApplicationEventCopyWith<$Res> {
  factory $ApplicationSubmittedCopyWith(ApplicationSubmitted value, $Res Function(ApplicationSubmitted) _then) = _$ApplicationSubmittedCopyWithImpl;
@useResult
$Res call({
 AppUser user, Job job, Cv? cv, String coverLetter
});




}
/// @nodoc
class _$ApplicationSubmittedCopyWithImpl<$Res>
    implements $ApplicationSubmittedCopyWith<$Res> {
  _$ApplicationSubmittedCopyWithImpl(this._self, this._then);

  final ApplicationSubmitted _self;
  final $Res Function(ApplicationSubmitted) _then;

/// Create a copy of ApplicationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,Object? job = null,Object? cv = freezed,Object? coverLetter = null,}) {
  return _then(ApplicationSubmitted(
user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,job: null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job,cv: freezed == cv ? _self.cv : cv // ignore: cast_nullable_to_non_nullable
as Cv?,coverLetter: null == coverLetter ? _self.coverLetter : coverLetter // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ApplicationCleared implements ApplicationEvent {
  const ApplicationCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ApplicationEvent.cleared()';
}


}




/// @nodoc
mixin _$ApplicationState {

 ViewStatus get status; String? get uid; List<JobApplication> get items; Object? get cursor; bool get hasMore; bool get loadingMore; Failure? get failure;/// Outcome of the last submission.
 ViewStatus get submitStatus; JobApplication? get submitted; Failure? get submitFailure;
/// Create a copy of ApplicationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApplicationStateCopyWith<ApplicationState> get copyWith => _$ApplicationStateCopyWithImpl<ApplicationState>(this as ApplicationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ApplicationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ApplicationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.cursor, _this.cursor)&&(identical(other.hasMore, _this.hasMore) || other.hasMore == _this.hasMore)&&(identical(other.loadingMore, _this.loadingMore) || other.loadingMore == _this.loadingMore)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.submitStatus, _this.submitStatus) || other.submitStatus == _this.submitStatus)&&(identical(other.submitted, _this.submitted) || other.submitted == _this.submitted)&&(identical(other.submitFailure, _this.submitFailure) || other.submitFailure == _this.submitFailure));
}


@override
int get hashCode {
  final _this = this as ApplicationState;
  return Object.hash(runtimeType,_this.status,_this.uid,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.cursor),_this.hasMore,_this.loadingMore,_this.failure,_this.submitStatus,_this.submitted,_this.submitFailure);
}

@override
String toString() {
  final _this = this as ApplicationState;
  return 'ApplicationState(status: ${_this.status}, uid: ${_this.uid}, items: ${_this.items}, cursor: ${_this.cursor}, hasMore: ${_this.hasMore}, loadingMore: ${_this.loadingMore}, failure: ${_this.failure}, submitStatus: ${_this.submitStatus}, submitted: ${_this.submitted}, submitFailure: ${_this.submitFailure})';
}


}

/// @nodoc
abstract mixin class $ApplicationStateCopyWith<$Res>  {
  factory $ApplicationStateCopyWith(ApplicationState value, $Res Function(ApplicationState) _then) = _$ApplicationStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, String? uid, List<JobApplication> items, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus submitStatus, JobApplication? submitted, Failure? submitFailure
});




}
/// @nodoc
class _$ApplicationStateCopyWithImpl<$Res>
    implements $ApplicationStateCopyWith<$Res> {
  _$ApplicationStateCopyWithImpl(this._self, this._then);

  final ApplicationState _self;
  final $Res Function(ApplicationState) _then;

/// Create a copy of ApplicationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? uid = freezed,Object? items = null,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? submitStatus = null,Object? submitted = freezed,Object? submitFailure = freezed,}) {
  return _then(ApplicationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<JobApplication>,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,submitted: freezed == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as JobApplication?,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [ApplicationState].
extension ApplicationStatePatterns on ApplicationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ApplicationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ApplicationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ApplicationState value)  $default,){
final _that = this;
switch (_that) {
case _ApplicationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ApplicationState value)?  $default,){
final _that = this;
switch (_that) {
case _ApplicationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<JobApplication> items,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus submitStatus,  JobApplication? submitted,  Failure? submitFailure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ApplicationState() when $default != null:
return $default(_that.status,_that.uid,_that.items,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.submitStatus,_that.submitted,_that.submitFailure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<JobApplication> items,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus submitStatus,  JobApplication? submitted,  Failure? submitFailure)  $default,) {final _that = this;
switch (_that) {
case _ApplicationState():
return $default(_that.status,_that.uid,_that.items,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.submitStatus,_that.submitted,_that.submitFailure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  String? uid,  List<JobApplication> items,  Object? cursor,  bool hasMore,  bool loadingMore,  Failure? failure,  ViewStatus submitStatus,  JobApplication? submitted,  Failure? submitFailure)?  $default,) {final _that = this;
switch (_that) {
case _ApplicationState() when $default != null:
return $default(_that.status,_that.uid,_that.items,_that.cursor,_that.hasMore,_that.loadingMore,_that.failure,_that.submitStatus,_that.submitted,_that.submitFailure);case _:
  return null;

}
}

}

/// @nodoc


class _ApplicationState implements ApplicationState {
  const _ApplicationState({this.status = ViewStatus.initial, this.uid,  List<JobApplication> items = const <JobApplication>[], this.cursor, this.hasMore = false, this.loadingMore = false, this.failure, this.submitStatus = ViewStatus.initial, this.submitted, this.submitFailure}): _items = items;
  

@override@JsonKey() final  ViewStatus status;
@override final  String? uid;
 final  List<JobApplication> _items;
@override@JsonKey() List<JobApplication> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  Object? cursor;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool loadingMore;
@override final  Failure? failure;
/// Outcome of the last submission.
@override@JsonKey() final  ViewStatus submitStatus;
@override final  JobApplication? submitted;
@override final  Failure? submitFailure;

/// Create a copy of ApplicationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApplicationStateCopyWith<_ApplicationState> get copyWith => __$ApplicationStateCopyWithImpl<_ApplicationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplicationState&&(identical(other.status, status) || other.status == status)&&(identical(other.uid, uid) || other.uid == uid)&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.cursor, cursor)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.loadingMore, loadingMore) || other.loadingMore == loadingMore)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.submitStatus, submitStatus) || other.submitStatus == submitStatus)&&(identical(other.submitted, submitted) || other.submitted == submitted)&&(identical(other.submitFailure, submitFailure) || other.submitFailure == submitFailure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,uid,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(cursor),hasMore,loadingMore,failure,submitStatus,submitted,submitFailure);
}

@override
String toString() {
    return 'ApplicationState(status: $status, uid: $uid, items: $items, cursor: $cursor, hasMore: $hasMore, loadingMore: $loadingMore, failure: $failure, submitStatus: $submitStatus, submitted: $submitted, submitFailure: $submitFailure)';
}


}

/// @nodoc
abstract mixin class _$ApplicationStateCopyWith<$Res> implements $ApplicationStateCopyWith<$Res> {
  factory _$ApplicationStateCopyWith(_ApplicationState value, $Res Function(_ApplicationState) _then) = __$ApplicationStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, String? uid, List<JobApplication> items, Object? cursor, bool hasMore, bool loadingMore, Failure? failure, ViewStatus submitStatus, JobApplication? submitted, Failure? submitFailure
});




}
/// @nodoc
class __$ApplicationStateCopyWithImpl<$Res>
    implements _$ApplicationStateCopyWith<$Res> {
  __$ApplicationStateCopyWithImpl(this._self, this._then);

  final _ApplicationState _self;
  final $Res Function(_ApplicationState) _then;

/// Create a copy of ApplicationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? uid = freezed,Object? items = null,Object? cursor = freezed,Object? hasMore = null,Object? loadingMore = null,Object? failure = freezed,Object? submitStatus = null,Object? submitted = freezed,Object? submitFailure = freezed,}) {
  return _then(_ApplicationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<JobApplication>,cursor: freezed == cursor ? _self.cursor : cursor ,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,loadingMore: null == loadingMore ? _self.loadingMore : loadingMore // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,submitStatus: null == submitStatus ? _self.submitStatus : submitStatus // ignore: cast_nullable_to_non_nullable
as ViewStatus,submitted: freezed == submitted ? _self.submitted : submitted // ignore: cast_nullable_to_non_nullable
as JobApplication?,submitFailure: freezed == submitFailure ? _self.submitFailure : submitFailure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
