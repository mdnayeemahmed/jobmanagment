import 'package:jobmanagment/core/errors/failure_mapper.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/cv_management/data/datasources/cv_local_datasource.dart';
import 'package:jobmanagment/features/cv_management/data/datasources/cv_remote_datasource.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/repositories/cv_repository.dart';

class CvRepositoryImpl implements CvRepository {
  const CvRepositoryImpl(this._remote, this._local);
  final CvRemoteDataSource _remote;
  final CvLocalDataSource _local;

  @override
  ResultFuture<List<Cv>> getCvs(String uid) =>
      guard(() async => (await _remote.getCvs(uid)).map((m) => m.toEntity()).toList());

  @override
  ResultFuture<CvFile?> pickFile() => guard(_local.pickFile);

  @override
  ResultFuture<Cv> upload(String uid, CvFile file, {Cv? replacing}) =>
      guard(() async => (await _remote.upload(uid, file, replacing: replacing)).toEntity());

  @override
  ResultFuture<void> delete(Cv cv) => guard(() => _remote.delete(cv));

  @override
  ResultFuture<bool> download({required String storagePath, required String fileName}) =>
      guard(() async => _local.saveToDevice(fileName, await _remote.getBytes(storagePath)));
}
