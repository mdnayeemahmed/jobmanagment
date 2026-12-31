import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/features/applications/data/models/interview_model.dart';
import 'package:jobmanagment/features/applications/data/models/job_application_model.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/jobs/data/datasources/job_remote_datasource.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';

abstract class ApplicationRemoteDataSource {
  Future<bool> exists(String id);
  Future<void> create(JobApplicationModel application);
  Future<PageResult<JobApplicationModel>> getMine(String uid, {Object? cursor});
  Future<PageResult<JobApplicationModel>> getForAdmin(
    String adminId, {
    String? jobId,
    ApplicationStatus? status,
    Object? cursor,
  });
  Future<JobApplicationModel> getById(String id);
  Future<void> updateStatus(JobApplication application, ApplicationStatus status);
  Future<InterviewModel?> getInterview(String applicationId);
  Future<List<InterviewModel>> getMyInterviews(String uid);
  Future<void> scheduleInterview(JobApplication application, InterviewModel interview);
  Future<void> cancelInterview(JobApplication application, ApplicationStatus nextStatus);
}

class ApplicationRemoteDataSourceImpl implements ApplicationRemoteDataSource {
  const ApplicationRemoteDataSourceImpl(this._firestore);
  final FirebaseFirestore _firestore;

  static const pageSize = 15;

  CollectionReference<Map<String, dynamic>> get _applications => _firestore.collection('applications');
  CollectionReference<Map<String, dynamic>> get _interviews => _firestore.collection('interviews');

  @override
  Future<bool> exists(String id) async => (await _applications.doc(id).get()).exists;

  /// A transaction re-reads both documents on the server, so the user gets the
  /// exact reason; the security rules stay the authority on the deadline.
  @override
  Future<void> create(JobApplicationModel application) {
    final entity = application.toEntity();
    final ref = _applications.doc(entity.id);
    return _firestore.runTransaction((tx) async {
      if ((await tx.get(ref)).exists) throw const ValidationFailure(FailureCode.alreadyApplied);
      final jobSnapshot = await tx.get(_firestore.collection('jobs').doc(entity.jobId));
      final data = jobSnapshot.data();
      if (data == null ||
          !JobModel.fromMap(entity.jobId, data).toEntity().acceptsApplications(DateTime.now())) {
        throw const ValidationFailure(FailureCode.jobClosed);
      }
      tx.set(ref, {
        ...application.toMap(),
        // Taken from the current job: it may have been edited since it was opened.
        'jobTitle': data['title'],
        'company': data['company'],
        'appliedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    });
  }

  Future<PageResult<JobApplicationModel>> _page(Query<Map<String, dynamic>> query, Object? cursor) async {
    final page = await fetchPage(
      query.orderBy('appliedAt', descending: true),
      cursor: cursor,
      limit: pageSize,
    );
    return PageResult(
      items: page.items.map((d) => JobApplicationModel.fromMap(d.id, d.data())).toList(),
      cursor: page.cursor,
      hasMore: page.hasMore,
    );
  }

  @override
  Future<PageResult<JobApplicationModel>> getMine(String uid, {Object? cursor}) =>
      _page(_applications.where('userId', isEqualTo: uid), cursor);

  @override
  Future<PageResult<JobApplicationModel>> getForAdmin(
    String adminId, {
    String? jobId,
    ApplicationStatus? status,
    Object? cursor,
  }) {
    var query = _applications.where('postedBy', isEqualTo: adminId);
    if (jobId != null) query = query.where('jobId', isEqualTo: jobId);
    if (status != null) query = query.where('status', isEqualTo: status.code);
    return _page(query, cursor);
  }

  @override
  Future<JobApplicationModel> getById(String id) async {
    final data = (await _applications.doc(id).get()).data();
    if (data == null) throw const NotFoundFailure();
    return JobApplicationModel.fromMap(id, data);
  }

  Map<String, dynamic> _statusUpdate(ApplicationStatus status) => {
    'status': status.code,
    'updatedAt': FieldValue.serverTimestamp(),
  };

  @override
  Future<void> updateStatus(JobApplication application, ApplicationStatus status) async {
    // Moving on from a pending interview also cancels it, so no reminder stays.
    if (application.status == ApplicationStatus.interviewScheduled) {
      final interview = (await getInterview(application.id))?.toEntity();
      if (interview != null && interview.isActive && interview.scheduledAt.isAfter(DateTime.now())) {
        return cancelInterview(application, status);
      }
    }
    await _applications.doc(application.id).update(_statusUpdate(status));
  }

  @override
  Future<InterviewModel?> getInterview(String applicationId) async {
    final data = (await _interviews.doc(applicationId).get()).data();
    return data == null ? null : InterviewModel.fromMap(data);
  }

  @override
  Future<List<InterviewModel>> getMyInterviews(String uid) async {
    final snapshot = await _interviews
        .where('userId', isEqualTo: uid)
        .where('status', isEqualTo: 'scheduled')
        .limit(50)
        .get();
    return snapshot.docs.map((d) => InterviewModel.fromMap(d.data())).toList();
  }

  @override
  Future<void> scheduleInterview(JobApplication application, InterviewModel interview) {
    final batch = _firestore.batch()
      ..set(_interviews.doc(application.id), {
        ...interview.toMap(),
        'jobId': application.jobId,
        'userId': application.userId,
        'postedBy': application.postedBy,
        'updatedAt': FieldValue.serverTimestamp(),
      })
      ..update(_applications.doc(application.id), _statusUpdate(ApplicationStatus.interviewScheduled));
    return batch.commit();
  }

  @override
  Future<void> cancelInterview(JobApplication application, ApplicationStatus nextStatus) {
    final batch = _firestore.batch()
      ..update(_interviews.doc(application.id), {
        'status': 'cancelled',
        'updatedAt': FieldValue.serverTimestamp(),
      })
      ..update(_applications.doc(application.id), _statusUpdate(nextStatus));
    return batch.commit();
  }
}
