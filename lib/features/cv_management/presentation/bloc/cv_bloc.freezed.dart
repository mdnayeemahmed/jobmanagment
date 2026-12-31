// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cv_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CvEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CvEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CvEvent()';
}


}

/// @nodoc
class $CvEventCopyWith<$Res>  {
$CvEventCopyWith(CvEvent _, $Res Function(CvEvent) __);
}


/// Adds pattern-matching-related methods to [CvEvent].
extension CvEventPatterns on CvEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CvLoadRequested value)?  loadRequested,TResult Function( CvUploadRequested value)?  uploadRequested,TResult Function( CvDeleteRequested value)?  deleteRequested,TResult Function( CvDownloadRequested value)?  downloadRequested,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CvLoadRequested() when loadRequested != null:
return loadRequested(_that);case CvUploadRequested() when uploadRequested != null:
return uploadRequested(_that);case CvDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case CvDownloadRequested() when downloadRequested != null:
return downloadRequested(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CvLoadRequested value)  loadRequested,required TResult Function( CvUploadRequested value)  uploadRequested,required TResult Function( CvDeleteRequested value)  deleteRequested,required TResult Function( CvDownloadRequested value)  downloadRequested,}){
final _that = this;
switch (_that) {
case CvLoadRequested():
return loadRequested(_that);case CvUploadRequested():
return uploadRequested(_that);case CvDeleteRequested():
return deleteRequested(_that);case CvDownloadRequested():
return downloadRequested(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CvLoadRequested value)?  loadRequested,TResult? Function( CvUploadRequested value)?  uploadRequested,TResult? Function( CvDeleteRequested value)?  deleteRequested,TResult? Function( CvDownloadRequested value)?  downloadRequested,}){
final _that = this;
switch (_that) {
case CvLoadRequested() when loadRequested != null:
return loadRequested(_that);case CvUploadRequested() when uploadRequested != null:
return uploadRequested(_that);case CvDeleteRequested() when deleteRequested != null:
return deleteRequested(_that);case CvDownloadRequested() when downloadRequested != null:
return downloadRequested(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String uid)?  loadRequested,TResult Function( Cv? replacing)?  uploadRequested,TResult Function( Cv cv)?  deleteRequested,TResult Function( String storagePath,  String fileName)?  downloadRequested,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CvLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case CvUploadRequested() when uploadRequested != null:
return uploadRequested(_that.replacing);case CvDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.cv);case CvDownloadRequested() when downloadRequested != null:
return downloadRequested(_that.storagePath,_that.fileName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String uid)  loadRequested,required TResult Function( Cv? replacing)  uploadRequested,required TResult Function( Cv cv)  deleteRequested,required TResult Function( String storagePath,  String fileName)  downloadRequested,}) {final _that = this;
switch (_that) {
case CvLoadRequested():
return loadRequested(_that.uid);case CvUploadRequested():
return uploadRequested(_that.replacing);case CvDeleteRequested():
return deleteRequested(_that.cv);case CvDownloadRequested():
return downloadRequested(_that.storagePath,_that.fileName);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String uid)?  loadRequested,TResult? Function( Cv? replacing)?  uploadRequested,TResult? Function( Cv cv)?  deleteRequested,TResult? Function( String storagePath,  String fileName)?  downloadRequested,}) {final _that = this;
switch (_that) {
case CvLoadRequested() when loadRequested != null:
return loadRequested(_that.uid);case CvUploadRequested() when uploadRequested != null:
return uploadRequested(_that.replacing);case CvDeleteRequested() when deleteRequested != null:
return deleteRequested(_that.cv);case CvDownloadRequested() when downloadRequested != null:
return downloadRequested(_that.storagePath,_that.fileName);case _:
  return null;

}
}

}

/// @nodoc


class CvLoadRequested implements CvEvent {
  const CvLoadRequested(this.uid);
  

 final  String uid;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvLoadRequestedCopyWith<CvLoadRequested> get copyWith => _$CvLoadRequestedCopyWithImpl<CvLoadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CvLoadRequested&&(identical(other.uid, uid) || other.uid == uid));
}


@override
int get hashCode {
    return Object.hash(runtimeType,uid);
}

@override
String toString() {
    return 'CvEvent.loadRequested(uid: $uid)';
}


}

/// @nodoc
abstract mixin class $CvLoadRequestedCopyWith<$Res> implements $CvEventCopyWith<$Res> {
  factory $CvLoadRequestedCopyWith(CvLoadRequested value, $Res Function(CvLoadRequested) _then) = _$CvLoadRequestedCopyWithImpl;
@useResult
$Res call({
 String uid
});




}
/// @nodoc
class _$CvLoadRequestedCopyWithImpl<$Res>
    implements $CvLoadRequestedCopyWith<$Res> {
  _$CvLoadRequestedCopyWithImpl(this._self, this._then);

  final CvLoadRequested _self;
  final $Res Function(CvLoadRequested) _then;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? uid = null,}) {
  return _then(CvLoadRequested(
null == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CvUploadRequested implements CvEvent {
  const CvUploadRequested({this.replacing});
  

 final  Cv? replacing;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvUploadRequestedCopyWith<CvUploadRequested> get copyWith => _$CvUploadRequestedCopyWithImpl<CvUploadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CvUploadRequested&&(identical(other.replacing, replacing) || other.replacing == replacing));
}


@override
int get hashCode {
    return Object.hash(runtimeType,replacing);
}

@override
String toString() {
    return 'CvEvent.uploadRequested(replacing: $replacing)';
}


}

/// @nodoc
abstract mixin class $CvUploadRequestedCopyWith<$Res> implements $CvEventCopyWith<$Res> {
  factory $CvUploadRequestedCopyWith(CvUploadRequested value, $Res Function(CvUploadRequested) _then) = _$CvUploadRequestedCopyWithImpl;
@useResult
$Res call({
 Cv? replacing
});




}
/// @nodoc
class _$CvUploadRequestedCopyWithImpl<$Res>
    implements $CvUploadRequestedCopyWith<$Res> {
  _$CvUploadRequestedCopyWithImpl(this._self, this._then);

  final CvUploadRequested _self;
  final $Res Function(CvUploadRequested) _then;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? replacing = freezed,}) {
  return _then(CvUploadRequested(
replacing: freezed == replacing ? _self.replacing : replacing // ignore: cast_nullable_to_non_nullable
as Cv?,
  ));
}


}

/// @nodoc


class CvDeleteRequested implements CvEvent {
  const CvDeleteRequested(this.cv);
  

 final  Cv cv;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvDeleteRequestedCopyWith<CvDeleteRequested> get copyWith => _$CvDeleteRequestedCopyWithImpl<CvDeleteRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CvDeleteRequested&&(identical(other.cv, cv) || other.cv == cv));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cv);
}

@override
String toString() {
    return 'CvEvent.deleteRequested(cv: $cv)';
}


}

/// @nodoc
abstract mixin class $CvDeleteRequestedCopyWith<$Res> implements $CvEventCopyWith<$Res> {
  factory $CvDeleteRequestedCopyWith(CvDeleteRequested value, $Res Function(CvDeleteRequested) _then) = _$CvDeleteRequestedCopyWithImpl;
@useResult
$Res call({
 Cv cv
});




}
/// @nodoc
class _$CvDeleteRequestedCopyWithImpl<$Res>
    implements $CvDeleteRequestedCopyWith<$Res> {
  _$CvDeleteRequestedCopyWithImpl(this._self, this._then);

  final CvDeleteRequested _self;
  final $Res Function(CvDeleteRequested) _then;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? cv = null,}) {
  return _then(CvDeleteRequested(
null == cv ? _self.cv : cv // ignore: cast_nullable_to_non_nullable
as Cv,
  ));
}


}

/// @nodoc


class CvDownloadRequested implements CvEvent {
  const CvDownloadRequested({required this.storagePath, required this.fileName});
  

 final  String storagePath;
 final  String fileName;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvDownloadRequestedCopyWith<CvDownloadRequested> get copyWith => _$CvDownloadRequestedCopyWithImpl<CvDownloadRequested>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CvDownloadRequested&&(identical(other.storagePath, storagePath) || other.storagePath == storagePath)&&(identical(other.fileName, fileName) || other.fileName == fileName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,storagePath,fileName);
}

@override
String toString() {
    return 'CvEvent.downloadRequested(storagePath: $storagePath, fileName: $fileName)';
}


}

/// @nodoc
abstract mixin class $CvDownloadRequestedCopyWith<$Res> implements $CvEventCopyWith<$Res> {
  factory $CvDownloadRequestedCopyWith(CvDownloadRequested value, $Res Function(CvDownloadRequested) _then) = _$CvDownloadRequestedCopyWithImpl;
@useResult
$Res call({
 String storagePath, String fileName
});




}
/// @nodoc
class _$CvDownloadRequestedCopyWithImpl<$Res>
    implements $CvDownloadRequestedCopyWith<$Res> {
  _$CvDownloadRequestedCopyWithImpl(this._self, this._then);

  final CvDownloadRequested _self;
  final $Res Function(CvDownloadRequested) _then;

/// Create a copy of CvEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? storagePath = null,Object? fileName = null,}) {
  return _then(CvDownloadRequested(
storagePath: null == storagePath ? _self.storagePath : storagePath // ignore: cast_nullable_to_non_nullable
as String,fileName: null == fileName ? _self.fileName : fileName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$CvState {

 ViewStatus get status; String? get uid; List<Cv> get cvs;/// True while a file is being uploaded, deleted or downloaded.
 bool get busy; CvNotice? get notice; Failure? get failure;
/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CvStateCopyWith<CvState> get copyWith => _$CvStateCopyWithImpl<CvState>(this as CvState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CvState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CvState&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.uid, _this.uid) || other.uid == _this.uid)&&const DeepCollectionEquality().equals(other.cvs, _this.cvs)&&(identical(other.busy, _this.busy) || other.busy == _this.busy)&&(identical(other.notice, _this.notice) || other.notice == _this.notice)&&(identical(other.failure, _this.failure) || other.failure == _this.failure));
}


@override
int get hashCode {
  final _this = this as CvState;
  return Object.hash(runtimeType,_this.status,_this.uid,const DeepCollectionEquality().hash(_this.cvs),_this.busy,_this.notice,_this.failure);
}

@override
String toString() {
  final _this = this as CvState;
  return 'CvState(status: ${_this.status}, uid: ${_this.uid}, cvs: ${_this.cvs}, busy: ${_this.busy}, notice: ${_this.notice}, failure: ${_this.failure})';
}


}

/// @nodoc
abstract mixin class $CvStateCopyWith<$Res>  {
  factory $CvStateCopyWith(CvState value, $Res Function(CvState) _then) = _$CvStateCopyWithImpl;
@useResult
$Res call({
 ViewStatus status, String? uid, List<Cv> cvs, bool busy, CvNotice? notice, Failure? failure
});




}
/// @nodoc
class _$CvStateCopyWithImpl<$Res>
    implements $CvStateCopyWith<$Res> {
  _$CvStateCopyWithImpl(this._self, this._then);

  final CvState _self;
  final $Res Function(CvState) _then;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? uid = freezed,Object? cvs = null,Object? busy = null,Object? notice = freezed,Object? failure = freezed,}) {
  return _then(CvState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,cvs: null == cvs ? _self.cvs : cvs // ignore: cast_nullable_to_non_nullable
as List<Cv>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as CvNotice?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}

}


/// Adds pattern-matching-related methods to [CvState].
extension CvStatePatterns on CvState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CvState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CvState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CvState value)  $default,){
final _that = this;
switch (_that) {
case _CvState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CvState value)?  $default,){
final _that = this;
switch (_that) {
case _CvState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<Cv> cvs,  bool busy,  CvNotice? notice,  Failure? failure)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CvState() when $default != null:
return $default(_that.status,_that.uid,_that.cvs,_that.busy,_that.notice,_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ViewStatus status,  String? uid,  List<Cv> cvs,  bool busy,  CvNotice? notice,  Failure? failure)  $default,) {final _that = this;
switch (_that) {
case _CvState():
return $default(_that.status,_that.uid,_that.cvs,_that.busy,_that.notice,_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ViewStatus status,  String? uid,  List<Cv> cvs,  bool busy,  CvNotice? notice,  Failure? failure)?  $default,) {final _that = this;
switch (_that) {
case _CvState() when $default != null:
return $default(_that.status,_that.uid,_that.cvs,_that.busy,_that.notice,_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _CvState implements CvState {
  const _CvState({this.status = ViewStatus.initial, this.uid,  List<Cv> cvs = const <Cv>[], this.busy = false, this.notice, this.failure}): _cvs = cvs;
  

@override@JsonKey() final  ViewStatus status;
@override final  String? uid;
 final  List<Cv> _cvs;
@override@JsonKey() List<Cv> get cvs {
  if (_cvs is EqualUnmodifiableListView) return _cvs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_cvs);
}

/// True while a file is being uploaded, deleted or downloaded.
@override@JsonKey() final  bool busy;
@override final  CvNotice? notice;
@override final  Failure? failure;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CvStateCopyWith<_CvState> get copyWith => __$CvStateCopyWithImpl<_CvState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CvState&&(identical(other.status, status) || other.status == status)&&(identical(other.uid, uid) || other.uid == uid)&&const DeepCollectionEquality().equals(other.cvs, _cvs)&&(identical(other.busy, busy) || other.busy == busy)&&(identical(other.notice, notice) || other.notice == notice)&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode {
    return Object.hash(runtimeType,status,uid,const DeepCollectionEquality().hash(_cvs),busy,notice,failure);
}

@override
String toString() {
    return 'CvState(status: $status, uid: $uid, cvs: $cvs, busy: $busy, notice: $notice, failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$CvStateCopyWith<$Res> implements $CvStateCopyWith<$Res> {
  factory _$CvStateCopyWith(_CvState value, $Res Function(_CvState) _then) = __$CvStateCopyWithImpl;
@override @useResult
$Res call({
 ViewStatus status, String? uid, List<Cv> cvs, bool busy, CvNotice? notice, Failure? failure
});




}
/// @nodoc
class __$CvStateCopyWithImpl<$Res>
    implements _$CvStateCopyWith<$Res> {
  __$CvStateCopyWithImpl(this._self, this._then);

  final _CvState _self;
  final $Res Function(_CvState) _then;

/// Create a copy of CvState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? uid = freezed,Object? cvs = null,Object? busy = null,Object? notice = freezed,Object? failure = freezed,}) {
  return _then(_CvState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ViewStatus,uid: freezed == uid ? _self.uid : uid // ignore: cast_nullable_to_non_nullable
as String?,cvs: null == cvs ? _self._cvs : cvs // ignore: cast_nullable_to_non_nullable
as List<Cv>,busy: null == busy ? _self.busy : busy // ignore: cast_nullable_to_non_nullable
as bool,notice: freezed == notice ? _self.notice : notice // ignore: cast_nullable_to_non_nullable
as CvNotice?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure?,
  ));
}


}

// dart format on
