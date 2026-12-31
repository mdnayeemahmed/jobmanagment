import 'dart:typed_data';

import 'package:equatable/equatable.dart';

/// A CV in the job seeker's private library.
class Cv extends Equatable {
  const Cv({
    required this.id,
    required this.userId,
    required this.fileName,
    required this.storagePath,
    required this.version,
    required this.sizeBytes,
    this.uploadedAt,
  });

  final String id;
  final String userId;
  final String fileName;
  final String storagePath;
  final int version;
  final int sizeBytes;
  final DateTime? uploadedAt;

  String get extension => fileName.split('.').last.toLowerCase();

  @override
  List<Object?> get props => [id, userId, fileName, storagePath, version, sizeBytes, uploadedAt];
}

/// A file chosen on the device, not uploaded yet.
class CvFile extends Equatable {
  const CvFile({required this.name, required this.bytes});
  final String name;
  final Uint8List bytes;

  String get extension => name.contains('.') ? name.split('.').last.toLowerCase() : '';

  @override
  List<Object?> get props => [name, bytes.length];
}
