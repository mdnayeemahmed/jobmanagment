import 'dart:typed_data';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/core/services/firestore_files.dart';
import 'package:jobmanagment/features/cv_management/data/models/cv_model.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';

abstract class CvRemoteDataSource {
  Future<List<CvModel>> getCvs(String uid);
  Future<CvModel> upload(String uid, CvFile file, {Cv? replacing});
  Future<void> delete(Cv cv);
  Future<Uint8List> getBytes(String storagePath);

  /// Freezes a copy of [cv] for one application and returns its path.
  Future<String> copyForApplication(Cv cv, String applicationId);
}

class CvRemoteDataSourceImpl implements CvRemoteDataSource {
  const CvRemoteDataSourceImpl(this._firestore, this._files);
  final FirebaseFirestore _firestore;
  final FirestoreFiles _files;

  CollectionReference<Map<String, dynamic>> get _resumes => _firestore.collection('resumes');

  @override
  Future<List<CvModel>> getCvs(String uid) async {
    final snapshot = await _resumes
        .where('userId', isEqualTo: uid)
        .orderBy('uploadedAt', descending: true)
        .limit(20)
        .get();
    return snapshot.docs.map((d) => CvModel.fromMap(d.id, d.data())).toList();
  }

  @override
  Future<CvModel> upload(String uid, CvFile file, {Cv? replacing}) async {
    final ref = replacing == null ? _resumes.doc() : _resumes.doc(replacing.id);
    final version = (replacing?.version ?? 0) + 1;
    final path = 'resume_files/$uid/files/${ref.id}_v$version.${file.extension}';
    final model = CvModel(
      Cv(
        id: ref.id,
        userId: uid,
        fileName: file.name,
        storagePath: path,
        version: version,
        sizeBytes: file.bytes.length,
        uploadedAt: DateTime.now().toUtc(),
      ),
    );
    await _files.commit((tx) {
      _files.put(tx, path, file.bytes);
      tx.set(ref, {...model.toMap(), 'uploadedAt': FieldValue.serverTimestamp()});
      if (replacing != null) _files.remove(tx, replacing.storagePath, sizeBytes: replacing.sizeBytes);
    });
    return model;
  }

  @override
  Future<void> delete(Cv cv) => _files.commit((tx) {
    // Submitted applications keep their own copy, so this never affects them.
    tx.delete(_resumes.doc(cv.id));
    _files.remove(tx, cv.storagePath, sizeBytes: cv.sizeBytes);
  });

  @override
  Future<Uint8List> getBytes(String storagePath) => _files.read(storagePath);

  @override
  Future<String> copyForApplication(Cv cv, String applicationId) async {
    final path = 'application_cvs/$applicationId';
    final bytes = await getBytes(cv.storagePath);
    await _files.commit((tx) {
      _files.put(tx, path, bytes);
      // An earlier attempt may have left a longer file behind.
      for (var i = FirestoreFiles.partCount(bytes.length); i < FirestoreFiles.maxParts; i++) {
        tx.delete(_firestore.doc('$path/parts/$i'));
      }
    });
    return path;
  }
}
