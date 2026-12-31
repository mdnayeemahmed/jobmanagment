import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';

abstract class JobRemoteDataSource {
  Future<PageResult<JobModel>> getPublishedJobs(JobFilter filter, {Object? cursor});
  Future<PageResult<JobModel>> getAdminJobs(String adminId, {JobStatus? status, Object? cursor});
  Future<JobModel> getJob(String id);
  Future<String> saveJob(JobModel job);
  Future<void> changeStatus(String jobId, JobStatus status);
}

class JobRemoteDataSourceImpl implements JobRemoteDataSource {
  const JobRemoteDataSourceImpl(this._firestore);
  final FirebaseFirestore _firestore;

  static const pageSize = 15;
  static const _maxScannedPages = 5;

  CollectionReference<Map<String, dynamic>> get _jobs => _firestore.collection('jobs');

  /// Search strategy: the first word is matched on the server against the job's
  /// indexed word prefixes; any further words narrow each page on the device.
  @override
  Future<PageResult<JobModel>> getPublishedJobs(JobFilter filter, {Object? cursor}) async {
    final terms = JobModel.words(filter.query)
        .map((w) => w.length > JobModel.maxPrefix ? w.substring(0, JobModel.maxPrefix) : w)
        .toList();

    var query = _jobs
        .where('status', isEqualTo: JobStatus.published.code)
        .where('deadline', isGreaterThan: Timestamp.now());
    if (filter.location.trim().isNotEmpty) {
      query = query.where('locationKey', isEqualTo: filter.location.trim().toLowerCase());
    }
    if (filter.category != null) query = query.where('category', isEqualTo: filter.category!.code);
    if (filter.type != null) query = query.where('jobType', isEqualTo: filter.type!.code);
    if (terms.isNotEmpty) query = query.where('keywords', arrayContains: terms.first);
    query = query.orderBy('deadline');
    if (filter.minSalary != null) {
      query = query.where('salaryMax', isGreaterThanOrEqualTo: filter.minSalary).orderBy('salaryMax');
    }

    // Skip over pages whose rows were all removed by the on-device word filter.
    var next = cursor;
    for (var i = 0; ; i++) {
      final page = await fetchPage(query, cursor: next, limit: pageSize);
      final items = page.items
          .where((d) {
            final keywords = (d.data()['keywords'] as List? ?? const []).toSet();
            return terms.skip(1).every(keywords.contains);
          })
          .map((d) => JobModel.fromMap(d.id, d.data()))
          .toList();
      if (items.isNotEmpty || !page.hasMore || i + 1 >= _maxScannedPages) {
        return PageResult(items: items, cursor: page.cursor, hasMore: page.hasMore);
      }
      next = page.cursor;
    }
  }

  @override
  Future<PageResult<JobModel>> getAdminJobs(String adminId, {JobStatus? status, Object? cursor}) async {
    var query = _jobs.where('postedBy', isEqualTo: adminId);
    if (status != null) query = query.where('status', isEqualTo: status.code);
    final page = await fetchPage(
      query.orderBy('createdAt', descending: true),
      cursor: cursor,
      limit: pageSize,
    );
    return PageResult(
      items: page.items.map((d) => JobModel.fromMap(d.id, d.data())).toList(),
      cursor: page.cursor,
      hasMore: page.hasMore,
    );
  }

  @override
  Future<JobModel> getJob(String id) async {
    final snapshot = await _jobs.doc(id).get();
    final data = snapshot.data();
    if (data == null) throw const NotFoundFailure();
    return JobModel.fromMap(id, data);
  }

  @override
  Future<String> saveJob(JobModel job) async {
    final entity = job.toEntity();
    final data = {...job.toMap(), 'updatedAt': FieldValue.serverTimestamp()};
    if (entity.id.isNotEmpty) {
      await _jobs.doc(entity.id).update(data);
      return entity.id;
    }
    final ref = await _jobs.add({
      ...data,
      'postedBy': entity.postedBy,
      'createdAt': FieldValue.serverTimestamp(),
    });
    return ref.id;
  }

  @override
  Future<void> changeStatus(String jobId, JobStatus status) =>
      _jobs.doc(jobId).update({'status': status.code, 'updatedAt': FieldValue.serverTimestamp()});
}

/// Loads one page and says whether another follows, by asking for one row extra.
Future<PageResult<QueryDocumentSnapshot<Map<String, dynamic>>>> fetchPage(
  Query<Map<String, dynamic>> query, {
  Object? cursor,
  required int limit,
}) async {
  var q = query.limit(limit + 1);
  if (cursor is DocumentSnapshot) q = q.startAfterDocument(cursor);
  final docs = (await q.get()).docs;
  final items = docs.take(limit).toList();
  return PageResult(items: items, cursor: items.lastOrNull ?? cursor, hasMore: docs.length > limit);
}
