part of 'cv_bloc.dart';

enum CvNotice { uploaded, deleted, downloaded }

@freezed
abstract class CvState with _$CvState {
  const factory CvState({
    @Default(ViewStatus.initial) ViewStatus status,
    String? uid,
    @Default(<Cv>[]) List<Cv> cvs,

    /// True while a file is being uploaded, deleted or downloaded.
    @Default(false) bool busy,
    CvNotice? notice,
    Failure? failure,
  }) = _CvState;
}
