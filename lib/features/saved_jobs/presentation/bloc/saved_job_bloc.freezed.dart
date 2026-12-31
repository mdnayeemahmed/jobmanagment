// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_job_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SavedJobEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedJobEvent()';
}


}

/// @nodoc
class $SavedJobEventCopyWith<$Res>  {
$SavedJobEventCopyWith(SavedJobEvent _, $Res Function(SavedJobEvent) __);
}


/// Adds pattern-matching-related methods to [SavedJobEvent].
extension SavedJobEventPatterns on SavedJobEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( SavedJobLoadRequested value)?  loadRequested,TResult Function( SavedJobToggled value)?  toggled,TResult Function( SavedJobRemoved value)?  removed,TResult Function( SavedJobReminderChanged value)?  reminderChanged,TResult Function( SavedJobCleared value)?  cleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case SavedJobLoadRequested() when loadRequested != null:
return loadRequested(_that);case SavedJobToggled() when toggled != null:
return toggled(_that);case SavedJobRemoved() when removed != null:
return removed(_that);case SavedJobReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case SavedJobCleared() when cleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( SavedJobLoadRequested value)  loadRequested,required TResult Function( SavedJobToggled value)  toggled,required TResult Function( SavedJobRemoved value)  removed,required TResult Function( SavedJobReminderChanged value)  reminderChanged,required TResult Function( SavedJobCleared value)  cleared,}){
final _that = this;
switch (_that) {
case SavedJobLoadRequested():
return loadRequested(_that);case SavedJobToggled():
return toggled(_that);case SavedJobRemoved():
return removed(_that);case SavedJobReminderChanged():
return reminderChanged(_that);case SavedJobCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( SavedJobLoadRequested value)?  loadRequested,TResult? Function( SavedJobToggled value)?  toggled,TResult? Function( SavedJobRemoved value)?  removed,TResult? Function( SavedJobReminderChanged value)?  reminderChanged,TResult? Function( SavedJobCleared value)?  cleared,}){
final _that = this;
switch (_that) {
case SavedJobLoadRequested() when loadRequested != null:
return loadRequested(_that);case SavedJobToggled() when toggled != null:
return toggled(_that);case SavedJobRemoved() when removed != null:
return removed(_that);case SavedJobReminderChanged() when reminderChanged != null:
return reminderChanged(_that);case SavedJobCleared() when cleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String uid)?  loadRequested,TResult Function( Job job)?  toggled,TResult Function( String jobId)?  removed,TResult Function( String jobId,  bool enabled)?  reminderChanged,TResult Function()?  cleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case SavedJobLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case SavedJobToggled() when toggled != null:
return toggled(_that.job);case SavedJobRemoved() when removed != null:
return removed(_that.jobId);case SavedJobReminderChanged() when reminderChanged != null:
return reminderChanged(_that.jobId,_that.enabled);case SavedJobCleared() when cleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String uid)  loadRequested,required TResult Function( Job job)  toggled,required TResult Function( String jobId)  removed,required TResult Function( String jobId,  bool enabled)  reminderChanged,required TResult Function()  cleared,}) {final _that = this;
switch (_that) {
case SavedJobLoadRequested():
return loadRequested(_that.uid);case SavedJobToggled():
return toggled(_that.job);case SavedJobRemoved():
return removed(_that.jobId);case SavedJobReminderChanged():
return reminderChanged(_that.jobId,_that.enabled);case SavedJobCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String uid)?  loadRequested,TResult? Function( Job job)?  toggled,TResult? Function( String jobId)?  removed,TResult? Function( String jobId,  bool enabled)?  reminderChanged,TResult? Function()?  cleared,}) {final _that = this;
switch (_that) {
case SavedJobLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case SavedJobToggled() when toggled != null:
return toggled(_that.job);case SavedJobRemoved() when removed != null:
return removed(_that.jobId);case SavedJobReminderChanged() when reminderChanged != null:
return reminderChanged(_that.jobId,_that.enabled);case SavedJobCleared() when cleared != null:
return cleared();case _:
  return null;

}
}

}

/// @nodoc


class SavedJobLoadRequested implements SavedJobEvent {
  const SavedJobLoadRequested(this.uid);
  

 final  String uid;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedJobLoadRequestedCopyWith<SavedJobLoadRequested> get copyWith => _$SavedJobLoadRequestedCopyWithImpl<SavedJobLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobLoadRequested&&(identical(other.uid, uid) || other.uid == uid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uid);
}

@override
String toString() {
    return 'SavedJobEvent.loadRequested(uid: $uid)';
}


}

/// @nodoc
abstract mixin class $SavedJobLoadRequestedCopyWith<$Res> implements $SavedJobEventCopyWith<$Res> {
  factory $SavedJobLoadRequestedCopyWith(SavedJobLoadRequested value, $Res Function(SavedJobLoadRequested) _then) = _$SavedJobLoadRequestedCopyWithImpl;
@useResult
$Res call({
 String uid
});




}
/// @nodoc
class _$SavedJobLoadRequestedCopyWithImpl<$Res>
    implements $SavedJobLoadRequestedCopyWith<$Res> {
  _$SavedJobLoadRequestedCopyWithImpl(this._self, this._then);

  final SavedJobLoadRequested _self;
  final $Res Function(SavedJobLoadRequested) _then;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uid = null,}) {
  return _then(SavedJobLoadRequested(
null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SavedJobToggled implements SavedJobEvent {
  const SavedJobToggled(this.job);
  

 final  Job job;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedJobToggledCopyWith<SavedJobToggled> get copyWith => _$SavedJobToggledCopyWithImpl<SavedJobToggled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobToggled&&(identical(other.job, job) || other.job == job));
}


@override
int get hashCode {
    return Object.hash(runtimeType,job);
}

@override
String toString() {
    return 'SavedJobEvent.toggled(job: $job)';
}


}

/// @nodoc
abstract mixin class $SavedJobToggledCopyWith<$Res> implements $SavedJobEventCopyWith<$Res> {
  factory $SavedJobToggledCopyWith(SavedJobToggled value, $Res Function(SavedJobToggled) _then) = _$SavedJobToggledCopyWithImpl;
@useResult
$Res call({
 Job job
});




}
/// @nodoc
class _$SavedJobToggledCopyWithImpl<$Res>
    implements $SavedJobToggledCopyWith<$Res> {
  _$SavedJobToggledCopyWithImpl(this._self, this._then);

  final SavedJobToggled _self;
  final $Res Function(SavedJobToggled) _then;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? job = null,}) {
  return _then(SavedJobToggled(
null == job ? _self.job : job // ignore: cast_nullable_to_non_nullable
as Job,
  ));
}


}

/// @nodoc


class SavedJobRemoved implements SavedJobEvent {
  const SavedJobRemoved(this.jobId);
  

 final  String jobId;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedJobRemovedCopyWith<SavedJobRemoved> get copyWith => _$SavedJobRemovedCopyWithImpl<SavedJobRemoved>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobRemoved&&(identical(other.jobId, jobId) || other.jobId == jobId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,jobId);
}

@override
String toString() {
    return 'SavedJobEvent.removed(jobId: $jobId)';
}


}

/// @nodoc
abstract mixin class $SavedJobRemovedCopyWith<$Res> implements $SavedJobEventCopyWith<$Res> {
  factory $SavedJobRemovedCopyWith(SavedJobRemoved value, $Res Function(SavedJobRemoved) _then) = _$SavedJobRemovedCopyWithImpl;
@useResult
$Res call({
 String jobId
});




}
/// @nodoc
class _$SavedJobRemovedCopyWithImpl<$Res>
    implements $SavedJobRemovedCopyWith<$Res> {
  _$SavedJobRemovedCopyWithImpl(this._self, this._then);

  final SavedJobRemoved _self;
  final $Res Function(SavedJobRemoved) _then;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? jobId = null,}) {
  return _then(SavedJobRemoved(
null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class SavedJobReminderChanged implements SavedJobEvent {
  const SavedJobReminderChanged(this.jobId, {required this.enabled});
  

 final  String jobId;
 final  bool enabled;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedJobReminderChangedCopyWith<SavedJobReminderChanged> get copyWith => _$SavedJobReminderChangedCopyWithImpl<SavedJobReminderChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobReminderChanged&&(identical(other.jobId, jobId) || other.jobId == jobId)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,jobId,enabled);
}

@override
String toString() {
    return 'SavedJobEvent.reminderChanged(jobId: $jobId, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $SavedJobReminderChangedCopyWith<$Res> implements $SavedJobEventCopyWith<$Res> {
  factory $SavedJobReminderChangedCopyWith(SavedJobReminderChanged value, $Res Function(SavedJobReminderChanged) _then) = _$SavedJobReminderChangedCopyWithImpl;
@useResult
$Res call({
 String jobId, bool enabled
});




}
/// @nodoc
class _$SavedJobReminderChangedCopyWithImpl<$Res>
    implements $SavedJobReminderChangedCopyWith<$Res> {
  _$SavedJobReminderChangedCopyWithImpl(this._self, this._then);

  final SavedJobReminderChanged _self;
  final $Res Function(SavedJobReminderChanged) _then;

/// Create a copy of SavedJobEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? jobId = null,Object? enabled = null,}) {
  return _then(SavedJobReminderChanged(
null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class SavedJobCleared implements SavedJobEvent {
  const SavedJobCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SavedJobEvent.cleared()';
}


}




/// @nodoc
mixin _$SavedJobState {

 ViewStatus get status; String? get uid; List<SavedJob> get items; Failure? get failure;/// What the last confirmed change was; [revision] makes each one distinct so
/// listeners can react by updating reminders.
 SavedJobChange? get change; String? get changedJobId; int get revision;
/// Create a copy of SavedJobState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SavedJobStateCopyWith<SavedJobState> get copyWith => _$SavedJobStateCopyWithImpl<SavedJobState>(this as SavedJobState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SavedJobState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SavedJobState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.failure, _this.failure) || other.failure == _this.failure)&&(identical(other.change, _this.change) || other.change == _this.change)&&(identical(other.changedJobId, _this.changedJobId) || other.changedJobId == _this.changedJobId)&&(identical(other.revision, _this.revision) || other.revision == _this.revision));
}


@override
int get hashCode {
  final _this = this as SavedJobState;
  return Object.hash(runtimeType,_this.status,_this.uid,const DeepCollectionEquality().hash(_this.items),_this.failure,_this.change,_this.changedJobId,_this.revision);
}

@override
String toString() {
  final _this = this as SavedJobState;
  return 'SavedJobState(status: ${_this.status}, uid: ${_this.uid}, items: ${_this.items}, failure: ${_this.failure}, change: ${_this.change}, changedJobId: ${_this.changedJobId}, revision: ${_this.revision})';
}


}

/// @nodoc
abstract mixin class $SavedJobStateCopyWith<$Res>  {
  factory $SavedJobStateCopyWith(SavedJobState value, $Res Function(SavedJobState) _then) = _$SavedJobStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, String? uid, List<SavedJob> items, Failure? failure, SavedJobChange? change, String? changedJobId, int revision
});




}
/// @nodoc
class _$SavedJobStateCopyWithImpl<$Res>
    implements $SavedJobStateCopyWith<$Res> {
  _$SavedJobStateCopyWithImpl(this._self, this._then);

  final SavedJobState _self;
  final $Res Function(SavedJobState) _then;

/// Create a copy of SavedJobState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? uid = freezed,Object? items = null,Object? failure = freezed,Object? change = freezed,Object? changedJobId = freezed,Object? revision = null,}) {
  return _then(SavedJobState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<SavedJob>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,change: freezed == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as SavedJobChange?,changedJobId: freezed == changedJobId ? _self.changedJobId : changedJobId // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [SavedJobState].
extension SavedJobStatePatterns on SavedJobState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SavedJobState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SavedJobState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SavedJobState value)  $default,){
final _that = this;
switch (_that) {
case _SavedJobState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SavedJobState value)?  $default,){
final _that = this;
switch (_that) {
case _SavedJobState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<SavedJob> items,  Failure? failure,  SavedJobChange? change,  String? changedJobId,  int revision)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SavedJobState() when $default != null:
return $default(_that.status,_that.uid,_that.items,_that.failure,_that.change,_that.changedJobId,_that.revision);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<SavedJob> items,  Failure? failure,  SavedJobChange? change,  String? changedJobId,  int revision)  $default,) {final _that = this;
switch (_that) {
case _SavedJobState():
return $default(_that.status,_that.uid,_that.items,_that.failure,_that.change,_that.changedJobId,_that.revision);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  String? uid,  List<SavedJob> items,  Failure? failure,  SavedJobChange? change,  String? changedJobId,  int revision)?  $default,) {final _that = this;
switch (_that) {
case _SavedJobState() when $default != null:
return $default(_that.status,_that.uid,_that.items,_that.failure,_that.change,_that.changedJobId,_that.revision);case _:
  return null;

}
}

}

/// @nodoc


class _SavedJobState extends SavedJobState {
  const _SavedJobState({this.status = ViewStatus.initial, this.uid,  List<SavedJob> items = const <SavedJob>[], this.failure, this.change, this.changedJobId, this.revision = 0}): _items = items,super._();
  

@override@JsonKey() final  ViewStatus status;
@override final  String? uid;
 final  List<SavedJob> _items;
@override@JsonKey() List<SavedJob> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override final  Failure? failure;
/// What the last confirmed change was; [revision] makes each one distinct so
/// listeners can react by updating reminders.
@override final  SavedJobChange? change;
@override final  String? changedJobId;
@override@JsonKey() final  int revision;

/// Create a copy of SavedJobState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SavedJobStateCopyWith<_SavedJobState> get copyWith => __$SavedJobStateCopyWithImpl<_SavedJobState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SavedJobState&&(identical(other.status, status) || other.status == status)&&(identical(other.uid, uid) || other.uid == uid)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.change, change) || other.change == change)&&(identical(other.changedJobId, changedJobId) || other.changedJobId == changedJobId)&&(identical(other.revision, revision) || other.revision == revision));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,uid,const DeepCollectionEquality().hash(_items),failure,change,changedJobId,revision);
}

@override
String toString() {
    return 'SavedJobState(status: $status, uid: $uid, items: $items, failure: $failure, change: $change, changedJobId: $changedJobId, revision: $revision)';
}


}

/// @nodoc
abstract mixin class _$SavedJobStateCopyWith<$Res> implements $SavedJobStateCopyWith<$Res> {
  factory _$SavedJobStateCopyWith(_SavedJobState value, $Res Function(_SavedJobState) _then) = __$SavedJobStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, String? uid, List<SavedJob> items, Failure? failure, SavedJobChange? change, String? changedJobId, int revision
});




}
/// @nodoc
class __$SavedJobStateCopyWithImpl<$Res>
    implements _$SavedJobStateCopyWith<$Res> {
  __$SavedJobStateCopyWithImpl(this._self, this._then);

  final _SavedJobState _self;
  final $Res Function(_SavedJobState) _then;

/// Create a copy of SavedJobState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? uid = freezed,Object? items = null,Object? failure = freezed,Object? change = freezed,Object? changedJobId = freezed,Object? revision = null,}) {
  return _then(_SavedJobState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<SavedJob>,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,change: freezed == change ? _self.change : change // ignore: cast_nullable_to_non_nullable
as SavedJobChange?,changedJobId: freezed == changedJobId ? _self.changedJobId : changedJobId // ignore: cast_nullable_to_non_nullable
as String?,revision: null == revision ? _self.revision : revision // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
