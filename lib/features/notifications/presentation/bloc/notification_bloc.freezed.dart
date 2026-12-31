// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notification_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent()';
}


}

/// @nodoc
class $NotificationEventCopyWith<$Res>  {
$NotificationEventCopyWith(NotificationEvent _, $Res Function(NotificationEvent) __);
}


/// Adds pattern-matching-related methods to [NotificationEvent].
extension NotificationEventPatterns on NotificationEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( NotificationInitialized value)?  initialized,TResult Function( NotificationSessionStarted value)?  sessionStarted,TResult Function( NotificationSessionEnded value)?  sessionEnded,TResult Function( NotificationSyncRequested value)?  syncRequested,TResult Function( NotificationJobRemindersCancelled value)?  jobRemindersCancelled,TResult Function( NotificationEnabledChanged value)?  enabledChanged,TResult Function( NotificationKindChanged value)?  kindChanged,TResult Function( NotificationExactAlarmsRequested value)?  exactAlarmsRequested,TResult Function( NotificationSystemSettingsRequested value)?  systemSettingsRequested,TResult Function( NotificationTapped value)?  tapped,TResult Function( NotificationTapHandled value)?  tapHandled,required TResult orElse(),}){
final _that = this;
switch (_that) {
case NotificationInitialized() when initialized != null:
return initialized(_that);case NotificationSessionStarted() when sessionStarted != null:
return sessionStarted(_that);case NotificationSessionEnded() when sessionEnded != null:
return sessionEnded(_that);case NotificationSyncRequested() when syncRequested != null:
return syncRequested(_that);case NotificationJobRemindersCancelled() when jobRemindersCancelled != null:
return jobRemindersCancelled(_that);case NotificationEnabledChanged() when enabledChanged != null:
return enabledChanged(_that);case NotificationKindChanged() when kindChanged != null:
return kindChanged(_that);case NotificationExactAlarmsRequested() when exactAlarmsRequested != null:
return exactAlarmsRequested(_that);case NotificationSystemSettingsRequested() when systemSettingsRequested != null:
return systemSettingsRequested(_that);case NotificationTapped() when tapped != null:
return tapped(_that);case NotificationTapHandled() when tapHandled != null:
return tapHandled(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( NotificationInitialized value)  initialized,required TResult Function( NotificationSessionStarted value)  sessionStarted,required TResult Function( NotificationSessionEnded value)  sessionEnded,required TResult Function( NotificationSyncRequested value)  syncRequested,required TResult Function( NotificationJobRemindersCancelled value)  jobRemindersCancelled,required TResult Function( NotificationEnabledChanged value)  enabledChanged,required TResult Function( NotificationKindChanged value)  kindChanged,required TResult Function( NotificationExactAlarmsRequested value)  exactAlarmsRequested,required TResult Function( NotificationSystemSettingsRequested value)  systemSettingsRequested,required TResult Function( NotificationTapped value)  tapped,required TResult Function( NotificationTapHandled value)  tapHandled,}){
final _that = this;
switch (_that) {
case NotificationInitialized():
return initialized(_that);case NotificationSessionStarted():
return sessionStarted(_that);case NotificationSessionEnded():
return sessionEnded(_that);case NotificationSyncRequested():
return syncRequested(_that);case NotificationJobRemindersCancelled():
return jobRemindersCancelled(_that);case NotificationEnabledChanged():
return enabledChanged(_that);case NotificationKindChanged():
return kindChanged(_that);case NotificationExactAlarmsRequested():
return exactAlarmsRequested(_that);case NotificationSystemSettingsRequested():
return systemSettingsRequested(_that);case NotificationTapped():
return tapped(_that);case NotificationTapHandled():
return tapHandled(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( NotificationInitialized value)?  initialized,TResult? Function( NotificationSessionStarted value)?  sessionStarted,TResult? Function( NotificationSessionEnded value)?  sessionEnded,TResult? Function( NotificationSyncRequested value)?  syncRequested,TResult? Function( NotificationJobRemindersCancelled value)?  jobRemindersCancelled,TResult? Function( NotificationEnabledChanged value)?  enabledChanged,TResult? Function( NotificationKindChanged value)?  kindChanged,TResult? Function( NotificationExactAlarmsRequested value)?  exactAlarmsRequested,TResult? Function( NotificationSystemSettingsRequested value)?  systemSettingsRequested,TResult? Function( NotificationTapped value)?  tapped,TResult? Function( NotificationTapHandled value)?  tapHandled,}){
final _that = this;
switch (_that) {
case NotificationInitialized() when initialized != null:
return initialized(_that);case NotificationSessionStarted() when sessionStarted != null:
return sessionStarted(_that);case NotificationSessionEnded() when sessionEnded != null:
return sessionEnded(_that);case NotificationSyncRequested() when syncRequested != null:
return syncRequested(_that);case NotificationJobRemindersCancelled() when jobRemindersCancelled != null:
return jobRemindersCancelled(_that);case NotificationEnabledChanged() when enabledChanged != null:
return enabledChanged(_that);case NotificationKindChanged() when kindChanged != null:
return kindChanged(_that);case NotificationExactAlarmsRequested() when exactAlarmsRequested != null:
return exactAlarmsRequested(_that);case NotificationSystemSettingsRequested() when systemSettingsRequested != null:
return systemSettingsRequested(_that);case NotificationTapped() when tapped != null:
return tapped(_that);case NotificationTapHandled() when tapHandled != null:
return tapHandled(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initialized,TResult Function( String uid)?  sessionStarted,TResult Function()?  sessionEnded,TResult Function()?  syncRequested,TResult Function( String jobId)?  jobRemindersCancelled,TResult Function( bool enabled)?  enabledChanged,TResult Function( ReminderKind kind,  bool enabled)?  kindChanged,TResult Function()?  exactAlarmsRequested,TResult Function()?  systemSettingsRequested,TResult Function( ReminderTap tap)?  tapped,TResult Function()?  tapHandled,required TResult orElse(),}) {final _that = this;
switch (_that) {
case NotificationInitialized() when initialized != null:
return initialized();case NotificationSessionStarted() when sessionStarted != null:
return sessionStarted(_that.uid);case NotificationSessionEnded() when sessionEnded != null:
return sessionEnded();case NotificationSyncRequested() when syncRequested != null:
return syncRequested();case NotificationJobRemindersCancelled() when jobRemindersCancelled != null:
return jobRemindersCancelled(_that.jobId);case NotificationEnabledChanged() when enabledChanged != null:
return enabledChanged(_that.enabled);case NotificationKindChanged() when kindChanged != null:
return kindChanged(_that.kind,_that.enabled);case NotificationExactAlarmsRequested() when exactAlarmsRequested != null:
return exactAlarmsRequested();case NotificationSystemSettingsRequested() when systemSettingsRequested != null:
return systemSettingsRequested();case NotificationTapped() when tapped != null:
return tapped(_that.tap);case NotificationTapHandled() when tapHandled != null:
return tapHandled();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initialized,required TResult Function( String uid)  sessionStarted,required TResult Function()  sessionEnded,required TResult Function()  syncRequested,required TResult Function( String jobId)  jobRemindersCancelled,required TResult Function( bool enabled)  enabledChanged,required TResult Function( ReminderKind kind,  bool enabled)  kindChanged,required TResult Function()  exactAlarmsRequested,required TResult Function()  systemSettingsRequested,required TResult Function( ReminderTap tap)  tapped,required TResult Function()  tapHandled,}) {final _that = this;
switch (_that) {
case NotificationInitialized():
return initialized();case NotificationSessionStarted():
return sessionStarted(_that.uid);case NotificationSessionEnded():
return sessionEnded();case NotificationSyncRequested():
return syncRequested();case NotificationJobRemindersCancelled():
return jobRemindersCancelled(_that.jobId);case NotificationEnabledChanged():
return enabledChanged(_that.enabled);case NotificationKindChanged():
return kindChanged(_that.kind,_that.enabled);case NotificationExactAlarmsRequested():
return exactAlarmsRequested();case NotificationSystemSettingsRequested():
return systemSettingsRequested();case NotificationTapped():
return tapped(_that.tap);case NotificationTapHandled():
return tapHandled();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initialized,TResult? Function( String uid)?  sessionStarted,TResult? Function()?  sessionEnded,TResult? Function()?  syncRequested,TResult? Function( String jobId)?  jobRemindersCancelled,TResult? Function( bool enabled)?  enabledChanged,TResult? Function( ReminderKind kind,  bool enabled)?  kindChanged,TResult? Function()?  exactAlarmsRequested,TResult? Function()?  systemSettingsRequested,TResult? Function( ReminderTap tap)?  tapped,TResult? Function()?  tapHandled,}) {final _that = this;
switch (_that) {
case NotificationInitialized() when initialized != null:
return initialized();case NotificationSessionStarted() when sessionStarted != null:
return sessionStarted(_that.uid);case NotificationSessionEnded() when sessionEnded != null:
return sessionEnded();case NotificationSyncRequested() when syncRequested != null:
return syncRequested();case NotificationJobRemindersCancelled() when jobRemindersCancelled != null:
return jobRemindersCancelled(_that.jobId);case NotificationEnabledChanged() when enabledChanged != null:
return enabledChanged(_that.enabled);case NotificationKindChanged() when kindChanged != null:
return kindChanged(_that.kind,_that.enabled);case NotificationExactAlarmsRequested() when exactAlarmsRequested != null:
return exactAlarmsRequested();case NotificationSystemSettingsRequested() when systemSettingsRequested != null:
return systemSettingsRequested();case NotificationTapped() when tapped != null:
return tapped(_that.tap);case NotificationTapHandled() when tapHandled != null:
return tapHandled();case _:
  return null;

}
}

}

/// @nodoc


class NotificationInitialized implements NotificationEvent {
  const NotificationInitialized();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationInitialized);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.initialized()';
}


}




/// @nodoc


class NotificationSessionStarted implements NotificationEvent {
  const NotificationSessionStarted(this.uid);
  

 final  String uid;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationSessionStartedCopyWith<NotificationSessionStarted> get copyWith => _$NotificationSessionStartedCopyWithImpl<NotificationSessionStarted>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSessionStarted&&(identical(other.uid, uid) || other.uid == uid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uid);
}

@override
String toString() {
    return 'NotificationEvent.sessionStarted(uid: $uid)';
}


}

/// @nodoc
abstract mixin class $NotificationSessionStartedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationSessionStartedCopyWith(NotificationSessionStarted value, $Res Function(NotificationSessionStarted) _then) = _$NotificationSessionStartedCopyWithImpl;
@useResult
$Res call({
 String uid
});




}
/// @nodoc
class _$NotificationSessionStartedCopyWithImpl<$Res>
    implements $NotificationSessionStartedCopyWith<$Res> {
  _$NotificationSessionStartedCopyWithImpl(this._self, this._then);

  final NotificationSessionStarted _self;
  final $Res Function(NotificationSessionStarted) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uid = null,}) {
  return _then(NotificationSessionStarted(
null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NotificationSessionEnded implements NotificationEvent {
  const NotificationSessionEnded();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSessionEnded);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.sessionEnded()';
}


}




/// @nodoc


class NotificationSyncRequested implements NotificationEvent {
  const NotificationSyncRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSyncRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.syncRequested()';
}


}




/// @nodoc


class NotificationJobRemindersCancelled implements NotificationEvent {
  const NotificationJobRemindersCancelled(this.jobId);
  

 final  String jobId;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationJobRemindersCancelledCopyWith<NotificationJobRemindersCancelled> get copyWith => _$NotificationJobRemindersCancelledCopyWithImpl<NotificationJobRemindersCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationJobRemindersCancelled&&(identical(other.jobId, jobId) || other.jobId == jobId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,jobId);
}

@override
String toString() {
    return 'NotificationEvent.jobRemindersCancelled(jobId: $jobId)';
}


}

/// @nodoc
abstract mixin class $NotificationJobRemindersCancelledCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationJobRemindersCancelledCopyWith(NotificationJobRemindersCancelled value, $Res Function(NotificationJobRemindersCancelled) _then) = _$NotificationJobRemindersCancelledCopyWithImpl;
@useResult
$Res call({
 String jobId
});




}
/// @nodoc
class _$NotificationJobRemindersCancelledCopyWithImpl<$Res>
    implements $NotificationJobRemindersCancelledCopyWith<$Res> {
  _$NotificationJobRemindersCancelledCopyWithImpl(this._self, this._then);

  final NotificationJobRemindersCancelled _self;
  final $Res Function(NotificationJobRemindersCancelled) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? jobId = null,}) {
  return _then(NotificationJobRemindersCancelled(
null == jobId ? _self.jobId : jobId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class NotificationEnabledChanged implements NotificationEvent {
  const NotificationEnabledChanged({required this.enabled});
  

 final  bool enabled;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationEnabledChangedCopyWith<NotificationEnabledChanged> get copyWith => _$NotificationEnabledChangedCopyWithImpl<NotificationEnabledChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationEnabledChanged&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled);
}

@override
String toString() {
    return 'NotificationEvent.enabledChanged(enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $NotificationEnabledChangedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationEnabledChangedCopyWith(NotificationEnabledChanged value, $Res Function(NotificationEnabledChanged) _then) = _$NotificationEnabledChangedCopyWithImpl;
@useResult
$Res call({
 bool enabled
});




}
/// @nodoc
class _$NotificationEnabledChangedCopyWithImpl<$Res>
    implements $NotificationEnabledChangedCopyWith<$Res> {
  _$NotificationEnabledChangedCopyWithImpl(this._self, this._then);

  final NotificationEnabledChanged _self;
  final $Res Function(NotificationEnabledChanged) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? enabled = null,}) {
  return _then(NotificationEnabledChanged(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NotificationKindChanged implements NotificationEvent {
  const NotificationKindChanged(this.kind, {required this.enabled});
  

 final  ReminderKind kind;
 final  bool enabled;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationKindChangedCopyWith<NotificationKindChanged> get copyWith => _$NotificationKindChangedCopyWithImpl<NotificationKindChanged>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationKindChanged&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.enabled, enabled) || other.enabled == enabled));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,enabled);
}

@override
String toString() {
    return 'NotificationEvent.kindChanged(kind: $kind, enabled: $enabled)';
}


}

/// @nodoc
abstract mixin class $NotificationKindChangedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationKindChangedCopyWith(NotificationKindChanged value, $Res Function(NotificationKindChanged) _then) = _$NotificationKindChangedCopyWithImpl;
@useResult
$Res call({
 ReminderKind kind, bool enabled
});




}
/// @nodoc
class _$NotificationKindChangedCopyWithImpl<$Res>
    implements $NotificationKindChangedCopyWith<$Res> {
  _$NotificationKindChangedCopyWithImpl(this._self, this._then);

  final NotificationKindChanged _self;
  final $Res Function(NotificationKindChanged) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? enabled = null,}) {
  return _then(NotificationKindChanged(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as ReminderKind,enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class NotificationExactAlarmsRequested implements NotificationEvent {
  const NotificationExactAlarmsRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationExactAlarmsRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.exactAlarmsRequested()';
}


}




/// @nodoc


class NotificationSystemSettingsRequested implements NotificationEvent {
  const NotificationSystemSettingsRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationSystemSettingsRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.systemSettingsRequested()';
}


}




/// @nodoc


class NotificationTapped implements NotificationEvent {
  const NotificationTapped(this.tap);
  

 final  ReminderTap tap;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationTappedCopyWith<NotificationTapped> get copyWith => _$NotificationTappedCopyWithImpl<NotificationTapped>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationTapped&&(identical(other.tap, tap) || other.tap == tap));
}


@override
int get hashCode {
    return Object.hash(runtimeType,tap);
}

@override
String toString() {
    return 'NotificationEvent.tapped(tap: $tap)';
}


}

/// @nodoc
abstract mixin class $NotificationTappedCopyWith<$Res> implements $NotificationEventCopyWith<$Res> {
  factory $NotificationTappedCopyWith(NotificationTapped value, $Res Function(NotificationTapped) _then) = _$NotificationTappedCopyWithImpl;
@useResult
$Res call({
 ReminderTap tap
});




}
/// @nodoc
class _$NotificationTappedCopyWithImpl<$Res>
    implements $NotificationTappedCopyWith<$Res> {
  _$NotificationTappedCopyWithImpl(this._self, this._then);

  final NotificationTapped _self;
  final $Res Function(NotificationTapped) _then;

/// Create a copy of NotificationEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tap = null,}) {
  return _then(NotificationTapped(
null == tap ? _self.tap : tap // ignore: cast_nullable_to_non_nullable
as ReminderTap,
  ));
}


}

/// @nodoc


class NotificationTapHandled implements NotificationEvent {
  const NotificationTapHandled();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationTapHandled);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'NotificationEvent.tapHandled()';
}


}




/// @nodoc
mixin _$NotificationState {

 ViewStatus get status; String? get uid; ReminderSettings get settings; ReminderPermission get permission; List<PendingReminder> get pending;/// A tapped reminder waiting for the session check before it opens a page.
 ReminderTap? get tap; Failure? get failure;
/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationStateCopyWith<NotificationState> get copyWith => _$NotificationStateCopyWithImpl<NotificationState>(this as NotificationState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&(identical(other.settings, _this.settings) || other.settings == _this.settings)&&(identical(other.permission, _this.permission) || other.permission == _this.permission)&&const DeepCollectionEquality().equals(other.pending, _this.pending)&&(identical(other.tap, _this.tap) || other.tap == _this.tap)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as NotificationState;
  return Object.hash(runtimeType,_this.status,_this.uid,_this.settings,_this.permission,const DeepCollectionEquality().hash(_this.pending),_this.tap,_this.failure);
}

@override
String toString() {
  final _this = this as NotificationState;
  return 'NotificationState(status: ${_this.status}, uid: ${_this.uid}, settings: ${_this.settings}, permission: ${_this.permission}, pending: ${_this.pending}, tap: ${_this.tap}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $NotificationStateCopyWith<$Res>  {
  factory $NotificationStateCopyWith(NotificationState value, $Res Function(NotificationState) _then) = _$NotificationStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, String? uid, ReminderSettings settings, ReminderPermission permission, List<PendingReminder> pending, ReminderTap? tap, Failure? failure
});




}
/// @nodoc
class _$NotificationStateCopyWithImpl<$Res>
    implements $NotificationStateCopyWith<$Res> {
  _$NotificationStateCopyWithImpl(this._self, this._then);

  final NotificationState _self;
  final $Res Function(NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? uid = freezed,Object? settings = null,Object? permission = null,Object? pending = null,Object? tap = freezed,Object? failure = freezed,}) {
  return _then(NotificationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as ReminderSettings,permission: null == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as ReminderPermission,pending: null == pending ? _self.pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingReminder>,tap: freezed == tap ? _self.tap : tap // ignore: cast_nullable_to_non_nullable
as ReminderTap?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [NotificationState].
extension NotificationStatePatterns on NotificationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  ReminderSettings settings,  ReminderPermission permission,  List<PendingReminder> pending,  ReminderTap? tap,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.uid,_that.settings,_that.permission,_that.pending,_that.tap,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  ReminderSettings settings,  ReminderPermission permission,  List<PendingReminder> pending,  ReminderTap? tap,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _NotificationState():
return $default(_that.status,_that.uid,_that.settings,_that.permission,_that.pending,_that.tap,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  String? uid,  ReminderSettings settings,  ReminderPermission permission,  List<PendingReminder> pending,  ReminderTap? tap,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _NotificationState() when $default != null:
return $default(_that.status,_that.uid,_that.settings,_that.permission,_that.pending,_that.tap,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationState implements NotificationState {
  const _NotificationState({this.status = ViewStatus.initial, this.uid, this.settings = const ReminderSettings(), this.permission = const ReminderPermission(granted: false, exact: false),  List<PendingReminder> pending = const <PendingReminder>[], this.tap, this.failure}): _pending = pending;
  

@override@JsonKey() final  ViewStatus status;
@override final  String? uid;
@override@JsonKey() final  ReminderSettings settings;
@override@JsonKey() final  ReminderPermission permission;
 final  List<PendingReminder> _pending;
@override@JsonKey() List<PendingReminder> get pending {
  if (_pending is EqualUnmodifiableListView) return _pending;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_pending);
}

/// A tapped reminder waiting for the session check before it opens a page.
@override final  ReminderTap? tap;
@override final  Failure? failure;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationStateCopyWith<_NotificationState> get copyWith => __$NotificationStateCopyWithImpl<_NotificationState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationState&&(identical(other.status, status) || other.status == status)&&(identical(other.uid, uid) || other.uid == uid)&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.permission, permission) || other.permission == permission)&&const DeepCollectionEquality().equals(other.pending, _pending)&&(identical(other.tap, tap) || other.tap == tap)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,uid,settings,permission,const DeepCollectionEquality().hash(_pending),tap,failure);
}

@override
String toString() {
    return 'NotificationState(status: $status, uid: $uid, settings: $settings, permission: $permission, pending: $pending, tap: $tap, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$NotificationStateCopyWith<$Res> implements $NotificationStateCopyWith<$Res> {
  factory _$NotificationStateCopyWith(_NotificationState value, $Res Function(_NotificationState) _then) = __$NotificationStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, String? uid, ReminderSettings settings, ReminderPermission permission, List<PendingReminder> pending, ReminderTap? tap, Failure? failure
});




}
/// @nodoc
class __$NotificationStateCopyWithImpl<$Res>
    implements _$NotificationStateCopyWith<$Res> {
  __$NotificationStateCopyWithImpl(this._self, this._then);

  final _NotificationState _self;
  final $Res Function(_NotificationState) _then;

/// Create a copy of NotificationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? uid = freezed,Object? settings = null,Object? permission = null,Object? pending = null,Object? tap = freezed,Object? failure = freezed,}) {
  return _then(_NotificationState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as ReminderSettings,permission: null == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as ReminderPermission,pending: null == pending ? _self._pending : pending // ignore: cast_nullable_to_non_nullable
as List<PendingReminder>,tap: freezed == tap ? _self.tap : tap // ignore: cast_nullable_to_non_nullable
as ReminderTap?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
