import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/usecases/cv_usecases.dart';

abstract class CvLocalDataSource {
  Future<CvFile?> pickFile();
  Future<bool> saveToDevice(String fileName, Uint8List bytes);
}

class CvLocalDataSourceImpl implements CvLocalDataSource {
  const CvLocalDataSourceImpl();

  @override
  Future<CvFile?> pickFile() async {
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ValidateCvUseCase.extensions,
    );
    if (file == null) return null;
    // Do not load a huge file just to reject it: one byte over is enough.
    if ((await file.length() ?? 0) > ValidateCvUseCase.maxBytes) {
      return CvFile(name: file.name, bytes: Uint8List(ValidateCvUseCase.maxBytes + 1));
    }
    return CvFile(name: file.name, bytes: await file.readAsBytes());
  }

  @override
  Future<bool> saveToDevice(String fileName, Uint8List bytes) async =>
      await FilePicker.saveFile(fileName: fileName, bytes: bytes) != null;
}
