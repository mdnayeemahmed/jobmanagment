import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/features/saved_jobs/data/models/saved_job_model.dart';

abstract class SavedJobRemoteDataSource {
  Future<List<SavedJobModel>> getSavedJobs(String uid);
  Future<void> saveJob(String uid, String jobId);
  Future<void> removeJob(String uid, String jobId);
  Future<void> setReminder(String uid, String jobId, bool enabled);
}

class SavedJobRemoteDataSourceImpl implements SavedJobRemoteDataSource {
  const SavedJobRemoteDataSourceImpl(this._firestore);
  final FirebaseFirestore _firestore;

  static const _maxSaved = 100;

  CollectionReference<Map<String, dynamic>> get _saved => _firestore.collection('savedJobs');

  @override
  Future<List<SavedJobModel>> getSavedJobs(String uid) async {
    final snapshot = await _saved
        .where('userId', isEqualTo: uid)
        .orderBy('savedAt', descending: true)
        .limit(_maxSaved)
        .get();
    return snapshot.docs.map((d) => SavedJobModel.fromMap(d.data())).toList();
  }

  @override
  Future<void> saveJob(String uid, String jobId) => _saved.doc('${uid}_$jobId').set({
    'userId': uid,
    'jobId': jobId,
    'reminderEnabled': true,
    'savedAt': FieldValue.serverTimestamp(),
  });

  @override
  Future<void> removeJob(String uid, String jobId) => _saved.doc('${uid}_$jobId').delete();

  @override
  Future<void> setReminder(String uid, String jobId, bool enabled) =>
      _saved.doc('${uid}_$jobId').update({'reminderEnabled': enabled});
}
