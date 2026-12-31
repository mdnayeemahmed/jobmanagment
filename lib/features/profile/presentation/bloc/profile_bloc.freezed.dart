// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProfileLoadRequested value)?  loadRequested,TResult Function( ProfileSaveRequested value)?  saveRequested,TResult Function( ProfilePhotoChangeRequested value)?  photoChangeRequested,TResult Function( ProfileCleared value)?  cleared,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProfileLoadRequested() when loadRequested != null:
return loadRequested(_that);case ProfileSaveRequested() when saveRequested != null:
return saveRequested(_that);case ProfilePhotoChangeRequested() when photoChangeRequested != null:
return photoChangeRequested(_that);case ProfileCleared() when cleared != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProfileLoadRequested value)  loadRequested,required TResult Function( ProfileSaveRequested value)  saveRequested,required TResult Function( ProfilePhotoChangeRequested value)  photoChangeRequested,required TResult Function( ProfileCleared value)  cleared,}){
final _that = this;
switch (_that) {
case ProfileLoadRequested():
return loadRequested(_that);case ProfileSaveRequested():
return saveRequested(_that);case ProfilePhotoChangeRequested():
return photoChangeRequested(_that);case ProfileCleared():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProfileLoadRequested value)?  loadRequested,TResult? Function( ProfileSaveRequested value)?  saveRequested,TResult? Function( ProfilePhotoChangeRequested value)?  photoChangeRequested,TResult? Function( ProfileCleared value)?  cleared,}){
final _that = this;
switch (_that) {
case ProfileLoadRequested() when loadRequested != null:
return loadRequested(_that);case ProfileSaveRequested() when saveRequested != null:
return saveRequested(_that);case ProfilePhotoChangeRequested() when photoChangeRequested != null:
return photoChangeRequested(_that);case ProfileCleared() when cleared != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( AppUser user)?  loadRequested,TResult Function( UserProfile profile)?  saveRequested,TResult Function()?  photoChangeRequested,TResult Function()?  cleared,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProfileLoadRequested() when loadRequested != null:
return loadRequested(_that.user);case ProfileSaveRequested() when saveRequested != null:
return saveRequested(_that.profile);case ProfilePhotoChangeRequested() when photoChangeRequested != null:
return photoChangeRequested();case ProfileCleared() when cleared != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( AppUser user)  loadRequested,required TResult Function( UserProfile profile)  saveRequested,required TResult Function()  photoChangeRequested,required TResult Function()  cleared,}) {final _that = this;
switch (_that) {
case ProfileLoadRequested():
return loadRequested(_that.user);case ProfileSaveRequested():
return saveRequested(_that.profile);case ProfilePhotoChangeRequested():
return photoChangeRequested();case ProfileCleared():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( AppUser user)?  loadRequested,TResult? Function( UserProfile profile)?  saveRequested,TResult? Function()?  photoChangeRequested,TResult? Function()?  cleared,}) {final _that = this;
switch (_that) {
case ProfileLoadRequested() when loadRequested != null:
return loadRequested(_that.user);case ProfileSaveRequested() when saveRequested != null:
return saveRequested(_that.profile);case ProfilePhotoChangeRequested() when photoChangeRequested != null:
return photoChangeRequested();case ProfileCleared() when cleared != null:
return cleared();case _:
  return null;

}
}

}

/// @nodoc


class ProfileLoadRequested implements ProfileEvent {
  const ProfileLoadRequested(this.user);
  

 final  AppUser user;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileLoadRequestedCopyWith<ProfileLoadRequested> get copyWith => _$ProfileLoadRequestedCopyWithImpl<ProfileLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileLoadRequested&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode {
    return Object.hash(runtimeType,user);
}

@override
String toString() {
    return 'ProfileEvent.loadRequested(user: $user)';
}


}

/// @nodoc
abstract mixin class $ProfileLoadRequestedCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $ProfileLoadRequestedCopyWith(ProfileLoadRequested value, $Res Function(ProfileLoadRequested) _then) = _$ProfileLoadRequestedCopyWithImpl;
@useResult
$Res call({
 AppUser user
});




}
/// @nodoc
class _$ProfileLoadRequestedCopyWithImpl<$Res>
    implements $ProfileLoadRequestedCopyWith<$Res> {
  _$ProfileLoadRequestedCopyWithImpl(this._self, this._then);

  final ProfileLoadRequested _self;
  final $Res Function(ProfileLoadRequested) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(ProfileLoadRequested(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser,
  ));
}


}

/// @nodoc


class ProfileSaveRequested implements ProfileEvent {
  const ProfileSaveRequested(this.profile);
  

 final  UserProfile profile;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileSaveRequestedCopyWith<ProfileSaveRequested> get copyWith => _$ProfileSaveRequestedCopyWithImpl<ProfileSaveRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileSaveRequested&&(identical(other.profile, profile) || other.profile == profile));
}


@override
int get hashCode {
    return Object.hash(runtimeType,profile);
}

@override
String toString() {
    return 'ProfileEvent.saveRequested(profile: $profile)';
}


}

/// @nodoc
abstract mixin class $ProfileSaveRequestedCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory $ProfileSaveRequestedCopyWith(ProfileSaveRequested value, $Res Function(ProfileSaveRequested) _then) = _$ProfileSaveRequestedCopyWithImpl;
@useResult
$Res call({
 UserProfile profile
});




}
/// @nodoc
class _$ProfileSaveRequestedCopyWithImpl<$Res>
    implements $ProfileSaveRequestedCopyWith<$Res> {
  _$ProfileSaveRequestedCopyWithImpl(this._self, this._then);

  final ProfileSaveRequested _self;
  final $Res Function(ProfileSaveRequested) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? profile = null,}) {
  return _then(ProfileSaveRequested(
null == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile,
  ));
}


}

/// @nodoc


class ProfilePhotoChangeRequested implements ProfileEvent {
  const ProfilePhotoChangeRequested();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfilePhotoChangeRequested);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.photoChangeRequested()';
}


}




/// @nodoc


class ProfileCleared implements ProfileEvent {
  const ProfileCleared();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileCleared);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'ProfileEvent.cleared()';
}


}




/// @nodoc
mixin _$ProfileState {

 ViewStatus get status; UserProfile? get profile; bool get saving; bool get saved; Failure? get failure;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.profile, _this.profile) || other.profile == _this.profile)&&(identical(other.saving, _this.saving) || other.saving == _this.saving)&&(identical(other.saved, _this.saved) || other.saved == _this.saved)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as ProfileState;
  return Object.hash(runtimeType,_this.status,_this.profile,_this.saving,_this.saved,_this.failure);
}

@override
String toString() {
  final _this = this as ProfileState;
  return 'ProfileState(status: ${_this.status}, profile: ${_this.profile}, saving: ${_this.saving}, saved: ${_this.saved}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, UserProfile? profile, bool saving, bool saved, Failure? failure
});




}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? profile = freezed,Object? saving = null,Object? saved = null,Object? failure = freezed,}) {
  return _then(ProfileState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  UserProfile? profile,  bool saving,  bool saved,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.profile,_that.saving,_that.saved,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  UserProfile? profile,  bool saving,  bool saved,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.status,_that.profile,_that.saving,_that.saved,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  UserProfile? profile,  bool saving,  bool saved,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.profile,_that.saving,_that.saved,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.status = ViewStatus.initial, this.profile, this.saving = false, this.saved = false, this.failure});
  

@override@JsonKey() final  ViewStatus status;
@override final  UserProfile? profile;
@override@JsonKey() final  bool saving;
@override@JsonKey() final  bool saved;
@override final  Failure? failure;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.profile, profile) || other.profile == profile)&&(identical(other.saving, saving) || other.saving == saving)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,profile,saving,saved,failure);
}

@override
String toString() {
    return 'ProfileState(status: $status, profile: $profile, saving: $saving, saved: $saved, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, UserProfile? profile, bool saving, bool saved, Failure? failure
});




}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? profile = freezed,Object? saving = null,Object? saved = null,Object? failure = freezed,}) {
  return _then(_ProfileState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,profile: freezed == profile ? _self.profile : profile // ignore: cast_nullable_to_non_nullable
as UserProfile?,saving: null == saving ? _self.saving : saving // ignore: cast_nullable_to_non_nullable
as bool,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
