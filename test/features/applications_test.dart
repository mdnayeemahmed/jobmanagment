import 'dart:typed_data';

import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/page_result.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/scheduler_bloc.dart';
import 'package:jobmanagment/features/applications/data/models/job_application_model.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/usecases/cv_usecases.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';
import 'package:mocktail/mocktail.dart';

import '../helpers.dart';

void main() {
  late MockApplicationRepository applications;
  late MockProfileRepository profiles;

  setUpAll(() {
    registerFallbackValue(makeJob());
    registerFallbackValue(cv);
    registerFallbackValue(seeker);
    registerFallbackValue(application);
    registerFallbackValue(application.applicant);
    registerFallbackValue(makeInterview());
    registerFallbackValue(ApplicationStatus.submitted);
    registerFallbackValue(CvFile(name: 'a.pdf', bytes: Uint8List(0)));
  });
  setUp(() {
    applications = MockApplicationRepository();
    profiles = MockProfileRepository();
    when(() => profiles.getProfile(any()))
        .thenAnswer((_) async => const Right(UserProfile(uid: 'u1', name: 'Sam', email: 'u1@example.com')));
    when(() => applications.getMyApplications(any(), cursor: any(named: 'cursor')))
        .thenAnswer((_) async => const Right(PageResult(items: [application])));
  });

  void answerSubmit(Either<Failure, JobApplication> result) => when(
    () => applications.submit(
      job: any(named: 'job'),
      uid: any(named: 'uid'),
      applicant: any(named: 'applicant'),
      cv: any(named: 'cv'),
      coverLetter: any(named: 'coverLetter'),
    ),
  ).thenAnswer((_) async => result);

  group('SubmitApplicationUseCase', () {
    late SubmitApplicationUseCase submit;
    setUp(() => submit = SubmitApplicationUseCase(applications, profiles, now: () => now));

    Future<void> expectRejected(AppUser user, Job job, Cv? file, FailureCode code) async {
      expect(
        await submit(user: user, job: job, cv: file),
        Left<Failure, JobApplication>(ValidationFailure(code)),
      );
      verifyZeroInteractions(applications);
    }

    test(
      'needs a verified email',
      () => expectRejected(unverified, makeJob(), cv, FailureCode.emailNotVerified),
    );
    test('needs a CV', () => expectRejected(seeker, makeJob(), null, FailureCode.cvRequired));
    test(
      'rejects an expired job that is still marked published',
      () => expectRejected(seeker, makeJob(deadline: now), cv, FailureCode.jobClosed),
    );
    test('sends the applicant details from the profile', () async {
      answerSubmit(const Right(application));
      expect((await submit(user: seeker, job: makeJob(), cv: cv)).isRight(), isTrue);
      verify(
        () => applications.submit(
          job: any(named: 'job'),
          uid: 'u1',
          applicant: const ApplicantSnapshot(name: 'Sam', email: 'u1@example.com'),
          cv: cv,
          coverLetter: '',
        ),
      ).called(1);
    });
  });

  group('ApplicationBloc', () {
    ApplicationBloc build() => ApplicationBloc(
      getMyApplications: GetMyApplicationsUseCase(applications),
      submitApplication: SubmitApplicationUseCase(applications, profiles, now: () => now),
    );
    ApplicationEvent submit() => ApplicationEvent.submitted(user: seeker, job: makeJob(), cv: cv);

    blocTest<ApplicationBloc, ApplicationState>(
      'a double tap submits once, then reloads the history',
      setUp: () => answerSubmit(const Right(application)),
      build: build,
      act: (b) => b
        ..add(submit())
        ..add(submit()),
      wait: const Duration(milliseconds: 20),
      verify: (b) {
        expect(b.state.submitStatus, ViewStatus.success);
        expect(b.state.items, [application]);
        verify(
          () => applications.submit(
            job: any(named: 'job'),
            uid: any(named: 'uid'),
            applicant: any(named: 'applicant'),
            cv: any(named: 'cv'),
            coverLetter: any(named: 'coverLetter'),
          ),
        ).called(1);
      },
    );
    blocTest<ApplicationBloc, ApplicationState>(
      'reports a duplicate application',
      setUp: () => answerSubmit(const Left(ValidationFailure(FailureCode.alreadyApplied))),
      build: build,
      act: (b) => b.add(submit()),
      verify: (b) => expect(b.state.submitFailure?.code, FailureCode.alreadyApplied),
    );
  });

  group('Admin actions', () {
    test('"interview scheduled" cannot be set by hand', () async {
      final result = await UpdateApplicationStatusUseCase(applications)(
        application,
        ApplicationStatus.interviewScheduled,
      );
      expect(result, const Left<Failure, void>(ValidationFailure(FailureCode.invalidInput)));
    });

    test('an interview needs a future time and a place or an https link', () async {
      when(() => applications.scheduleInterview(any(), any())).thenAnswer((_) async => const Right(null));
      final schedule = ScheduleInterviewUseCase(applications, now: () => now);
      Future<FailureCode?> code(String location, String link, [DateTime? at]) async => (await schedule(
        application,
        makeInterview(at: at, location: location, link: link),
      )).fold((f) => f.code, (_) => null);

      expect(await code('HQ', '', now), FailureCode.interviewInPast);
      expect(await code('', ''), FailureCode.interviewPlaceRequired);
      expect(await code('', 'javascript:alert(1)'), FailureCode.invalidInput);
      expect(await code('', 'http://meet.example.com'), FailureCode.invalidInput);
      expect(await code('', 'https://meet.example.com/x'), isNull);
    });

    blocTest<SchedulerBloc, SchedulerState>(
      'SchedulerBloc reports success',
      setUp: () => when(() => applications.cancelInterview(any())).thenAnswer((_) async => const Right(null)),
      build: () => SchedulerBloc(
        schedule: ScheduleInterviewUseCase(applications),
        cancel: CancelInterviewUseCase(applications),
      ),
      act: (b) => b.add(const SchedulerEvent.cancelRequested(application)),
      expect: () => const [
        SchedulerState(status: ViewStatus.loading),
        SchedulerState(status: ViewStatus.success),
      ],
    );
  });

  test('JobApplicationModel round-trips', () {
    expect(
      JobApplicationModel.fromMap(application.id, const JobApplicationModel(application).toMap()).toEntity(),
      application,
    );
  });

  group('CV', () {
    const validate = ValidateCvUseCase();
    CvFile file(String name, List<int> bytes) => CvFile(name: name, bytes: Uint8List.fromList(bytes));
    FailureCode? code(CvFile f) => validate(f).fold((f) => f.code, (_) => null);
    const pdf = [0x25, 0x50, 0x44, 0x46, 0x2D];

    test('accepts real PDF and DOCX files only', () {
      expect(code(file('cv.PDF', pdf)), isNull);
      expect(code(file('cv.docx', [0x50, 0x4B, 0x03, 0x04])), isNull);
      expect(code(file('cv.exe', pdf)), FailureCode.cvUnsupportedType);
      expect(code(file('renamed.pdf', [0x4D, 0x5A, 0, 0])), FailureCode.cvUnsupportedType);
      expect(code(file('cv', pdf)), FailureCode.cvUnsupportedType);
      expect(code(file('cv.pdf', [])), FailureCode.cvEmpty);
    });

    test('limits the size to 5 MB', () {
      Uint8List bytes(int size) => Uint8List(size)..setAll(0, pdf);
      expect(code(CvFile(name: 'a.pdf', bytes: bytes(ValidateCvUseCase.maxBytes))), isNull);
      expect(
        code(CvFile(name: 'a.pdf', bytes: bytes(ValidateCvUseCase.maxBytes + 1))),
        FailureCode.cvTooLarge,
      );
    });

    blocTest<CvBloc, CvState>(
      'an invalid file is reported and never uploaded',
      build: () {
        final cvs = MockCvRepository();
        when(() => cvs.getCvs(any())).thenAnswer((_) async => const Right([]));
        when(cvs.pickFile).thenAnswer((_) async => Right(file('cv.txt', pdf)));
        return CvBloc(
          getCvs: GetCvsUseCase(cvs),
          uploadCv: PickAndUploadCvUseCase(cvs, validate),
          deleteCv: DeleteCvUseCase(cvs),
          downloadCv: DownloadCvUseCase(cvs),
        );
      },
      act: (b) async {
        b.add(const CvEvent.loadRequested('u1'));
        await b.stream.firstWhere((s) => s.status == ViewStatus.empty);
        b.add(const CvEvent.uploadRequested());
      },
      wait: const Duration(milliseconds: 10),
      verify: (b) {
        expect(b.state.failure?.code, FailureCode.cvUnsupportedType);
        expect(b.state.busy, isFalse);
      },
    );
  });
}
