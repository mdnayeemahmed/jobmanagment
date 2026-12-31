import 'package:dartz/dartz.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/repositories/cv_repository.dart';

class GetCvsUseCase {
  const GetCvsUseCase(this._repository);
  final CvRepository _repository;
  ResultFuture<List<Cv>> call(String uid) => _repository.getCvs(uid);
}

/// Checks a CV by size, extension and leading bytes, so a renamed file is caught.
class ValidateCvUseCase {
  const ValidateCvUseCase();

  static const maxBytes = 5 * 1024 * 1024;
  static const _signatures = {
    'pdf': [0x25, 0x50, 0x44, 0x46], // %PDF
    'docx': [0x50, 0x4B, 0x03, 0x04], // a ZIP container
  };
  static List<String> get extensions => _signatures.keys.toList();

  Either<Failure, CvFile> call(CvFile file) {
    final signature = _signatures[file.extension];
    if (signature == null) return const Left(ValidationFailure(FailureCode.cvUnsupportedType));
    if (file.bytes.isEmpty) return const Left(ValidationFailure(FailureCode.cvEmpty));
    if (file.bytes.length > maxBytes) return const Left(ValidationFailure(FailureCode.cvTooLarge));
    for (var i = 0; i < signature.length; i++) {
      if (i >= file.bytes.length || file.bytes[i] != signature[i]) {
        return const Left(ValidationFailure(FailureCode.cvUnsupportedType));
      }
    }
    return Right(file);
  }
}

class PickAndUploadCvUseCase {
  const PickAndUploadCvUseCase(this._repository, this._validate);
  final CvRepository _repository;
  final ValidateCvUseCase _validate;

  /// Right(null) means the user closed the picker.
  ResultFuture<Cv?> call(String uid, {Cv? replacing}) async {
    final picked = await _repository.pickFile();
    return picked.fold((f) async => Left(f), (file) async {
      if (file == null) return const Right(null);
      return _validate(file)
          .fold((f) async => Left(f), (valid) => _repository.upload(uid, valid, replacing: replacing));
    });
  }
}

class DeleteCvUseCase {
  const DeleteCvUseCase(this._repository);
  final CvRepository _repository;
  ResultFuture<void> call(Cv cv) => _repository.delete(cv);
}

class DownloadCvUseCase {
  const DownloadCvUseCase(this._repository);
  final CvRepository _repository;
  ResultFuture<bool> call({required String storagePath, required String fileName}) =>
      _repository.download(storagePath: storagePath, fileName: fileName);
}
