import 'package:bloc_test/bloc_test.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show Timestamp;
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/jobs/data/models/job_model.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job_filter.dart';
import 'package:jobmanagment/features/jobs/domain/usecases/job_usecases.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

void main() {
  late MockJobRepository repository;

  setUpAll(() {
    registerFallbackValue(const JobFilter());
    registerFallbackValue(makeJob());
    registerFallbackValue(JobStatus.draft);
  });
  setUp(() => repository = MockJobRepository());

  group('Job', () {
    test('accepts applications only while published and between its dates', () {
      expect(makeJob().acceptsApplications(now), isTrue);
      for (final status in JobStatus.values.where((s) => s != JobStatus.published)) {
        expect(makeJob(status: status).acceptsApplications(now), isFalse);
      }
      expect(makeJob(deadline: now).acceptsApplications(now), isFalse);
      expect(makeJob(opening: now.add(const Duration(hours: 1))).acceptsApplications(now), isFalse);
    });
  });

  group('SaveJobUseCase', () {
    late SaveJobUseCase useCase;
    setUp(() {
      useCase = SaveJobUseCase(repository, now: () => now);
      when(() => repository.saveJob(any())).thenAnswer((_) async => const Right('id'));
    });

    Future<void> expectRejected(Job job, FailureCode code) async {
      expect(await useCase(job), Left<Failure, String>(ValidationFailure(code)));
      verifyNever(() => repository.saveJob(any()));
    }

    test(
      'rejects a deadline before the opening date',
      () => expectRejected(
        makeJob(opening: now.add(const Duration(days: 20))),
        FailureCode.deadlineBeforeOpening,
      ),
    );
    test(
      'rejects publishing with a past deadline',
      () => expectRejected(
        makeJob(opening: now.subtract(const Duration(days: 5)), deadline: now),
        FailureCode.deadlineInPast,
      ),
    );
    test(
      'rejects a reversed salary range',
      () => expectRejected(makeJob(salaryMin: 30), FailureCode.invalidInput),
    );
    test('allows a draft whose deadline has passed', () async {
      final draft = makeJob(status: JobStatus.draft, deadline: now.subtract(const Duration(hours: 1)));
      expect(await useCase(draft), const Right<Failure, String>('id'));
    });
  });

  group('JobModel', () {
    test('round-trips through its stored form with UTC dates', () {
      final job = makeJob();
      final map = {...JobModel(job).toMap(), 'postedBy': 'a1'};
      expect(map['deadline'], isA<Timestamp>());
      final restored = JobModel.fromMap('j1', map).toEntity();
      expect(restored, job);
      expect(restored.deadline.isUtc, isTrue);
    });

    test('indexes word prefixes for search', () {
      final keywords = JobModel.keywordsFor(makeJob());
      expect(keywords, containsAll(['fl', 'flutter', 'acme', 'dhak', 'engineering']));
      expect(keywords, isNot(contains('f')));
      expect(JobModel.words('C++ & Zürich ঢাকা'), ['c++', 'zürich', 'ঢাকা']);
    });
  });

  group('JobBloc', () {
    JobBloc build() => JobBloc(
      getPublishedJobs: GetPublishedJobsUseCase(repository),
      getAdminJobs: GetAdminJobsUseCase(repository),
      saveJob: SaveJobUseCase(repository, now: () => now),
      changeStatus: ChangeJobStatusUseCase(repository, now: () => now),
    );
    void answer(Either<Failure, PageResult<Job>> result) =>
        when(() => repository.getPublishedJobs(any(), cursor: any(named: 'cursor')))
            .thenAnswer((_) async => result);

    blocTest<JobBloc, JobState>(
      'loads jobs',
      setUp: () => answer(Right(PageResult(items: [makeJob()]))),
      build: build,
      act: (b) => b.add(const JobEvent.loadRequested()),
      expect: () => [
        isA<JobState>().having((s) => s.status, 'status', ViewStatus.loading),
        isA<JobState>()
            .having((s) => s.status, 'status', ViewStatus.success)
            .having((s) => s.jobs.length, 'jobs', 1),
      ],
    );
    blocTest<JobBloc, JobState>(
      'reports an empty result',
      setUp: () => answer(const Right(PageResult(items: []))),
      build: build,
      act: (b) => b.add(const JobEvent.loadRequested()),
      verify: (b) => expect(b.state.status, ViewStatus.empty),
    );
    blocTest<JobBloc, JobState>(
      'reports a failure',
      setUp: () => answer(const Left(NetworkFailure())),
      build: build,
      act: (b) => b.add(const JobEvent.loadRequested()),
      verify: (b) {
        expect(b.state.status, ViewStatus.failure);
        expect(b.state.failure, const NetworkFailure());
      },
    );
    blocTest<JobBloc, JobState>(
      'appends the next page using the cursor',
      setUp: () {
        when(() => repository.getPublishedJobs(any()))
            .thenAnswer((_) async => Right(PageResult(items: [makeJob()], cursor: 'c1', hasMore: true)));
        when(() => repository.getPublishedJobs(any(), cursor: 'c1'))
            .thenAnswer((_) async => Right(PageResult(items: [makeJob(id: 'j2')])));
      },
      build: build,
      act: (b) async {
        b.add(const JobEvent.loadRequested());
        await b.stream.firstWhere((s) => s.status == ViewStatus.success);
        b.add(const JobEvent.nextPageRequested());
      },
      wait: const Duration(milliseconds: 10),
      verify: (b) {
        expect(b.state.jobs.map((j) => j.id), ['j1', 'j2']);
        expect(b.state.hasMore, isFalse);
      },
    );
    blocTest<JobBloc, JobState>(
      'ignores a slow answer to an older search',
      setUp: () => when(() => repository.getPublishedJobs(any())).thenAnswer((call) async {
        final query = (call.positionalArguments.first as JobFilter).query;
        await Future<void>.delayed(Duration(milliseconds: query == 'old' ? 40 : 5));
        return Right(PageResult(items: [makeJob(id: query)]));
      }),
      build: build,
      act: (b) => b
        ..add(const JobEvent.filterChanged(JobFilter(query: 'old')))
        ..add(const JobEvent.filterChanged(JobFilter(query: 'new'))),
      wait: const Duration(milliseconds: 80),
      verify: (b) => expect(b.state.jobs.single.id, 'new'),
    );
    blocTest<JobBloc, JobState>(
      'refuses to republish an expired job',
      build: build,
      act: (b) => b.add(
        JobEvent.statusChangeRequested(makeJob(status: JobStatus.closed, deadline: now), JobStatus.published),
      ),
      verify: (b) {
        expect(b.state.actionFailure, const ValidationFailure(FailureCode.deadlineInPast));
        verifyNever(() => repository.changeStatus(any(), any()));
      },
    );
  });
}
