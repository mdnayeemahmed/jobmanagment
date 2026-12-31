part of 'cv_bloc.dart';

@freezed
sealed class CvEvent with _$CvEvent {
  const factory CvEvent.loadRequested(String uid) = CvLoadRequested;
  const factory CvEvent.uploadRequested({Cv? replacing}) = CvUploadRequested;
  const factory CvEvent.deleteRequested(Cv cv) = CvDeleteRequested;
  const factory CvEvent.downloadRequested({required String storagePath, required String fileName}) =
      CvDownloadRequested;
}
