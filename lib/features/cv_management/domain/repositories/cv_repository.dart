import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';

abstract class CvRepository {
  ResultFuture<List<Cv>> getCvs(String uid);

  /// Opens the system file picker. Null when the user cancels.
  ResultFuture<CvFile?> pickFile();

  /// Uploads a new CV, or a new version of [replacing].
  ResultFuture<Cv> upload(String uid, CvFile file, {Cv? replacing});
  ResultFuture<void> delete(Cv cv);

  /// Fetches the file and lets the user choose where to save it.
  /// False when they cancel.
  ResultFuture<bool> download({required String storagePath, required String fileName});
}
