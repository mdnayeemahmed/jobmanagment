import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';

class CvModel {
  const CvModel(this._cv);
  final Cv _cv;

  factory CvModel.fromMap(String id, Map<String, dynamic> map) => CvModel(
    Cv(
      id: id,
      userId: map['userId'] as String? ?? '',
      fileName: map['fileName'] as String? ?? '',
      storagePath: map['storagePath'] as String? ?? '',
      version: (map['version'] as num? ?? 1).toInt(),
      sizeBytes: (map['sizeBytes'] as num? ?? 0).toInt(),
      uploadedAt: utcDate(map['uploadedAt']),
    ),
  );

  Map<String, dynamic> toMap() => {
    'userId': _cv.userId,
    'fileName': _cv.fileName,
    'storagePath': _cv.storagePath,
    'version': _cv.version,
    'sizeBytes': _cv.sizeBytes,
  };

  Cv toEntity() => _cv;
}
