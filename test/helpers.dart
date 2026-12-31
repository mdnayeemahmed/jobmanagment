import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:jobmanagment/core/theme/app_theme.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/repositories/application_repository.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/domain/repositories/auth_repository.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/repositories/cv_repository.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/jobs/domain/repositories/job_repository.dart';
import 'package:jobmanagment/features/notifications/domain/repositories/notification_repository.dart';
import 'package:jobmanagment/features/profile/domain/repositories/profile_repository.dart';
import 'package:jobmanagment/features/saved_jobs/domain/repositories/saved_job_repository.dart';
import 'package:jobmanagment/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockJobRepository extends Mock implements JobRepository {}

class MockApplicationRepository extends Mock implements ApplicationRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockSavedJobRepository extends Mock implements SavedJobRepository {}

class MockCvRepository extends Mock implements CvRepository {}

class MockNotificationRepository extends Mock implements NotificationRepository {}

final now = DateTime.utc(2030, 1, 10, 12);

const seeker = AppUser(uid: 'u1', email: 'u1@example.com', emailVerified: true, role: UserRole.jobSeeker);
const unverified = AppUser(
  uid: 'u1',
  email: 'u1@example.com',
  emailVerified: false,
  role: UserRole.jobSeeker,
);
const admin = AppUser(uid: 'a1', email: 'a1@example.com', emailVerified: true, role: UserRole.admin);

Job makeJob({
  String id = 'j1',
  JobStatus status = JobStatus.published,
  DateTime? opening,
  DateTime? deadline,
  int salaryMin = 10,
  int salaryMax = 20,
}) => Job(
  id: id,
  title: 'Flutter Developer',
  company: 'Acme',
  description: 'Build apps',
  salaryMin: salaryMin,
  salaryMax: salaryMax,
  location: 'Dhaka',
  category: JobCategory.engineering,
  type: JobType.fullTime,
  vacancies: 1,
  openingDate: opening ?? now.subtract(const Duration(days: 1)),
  deadline: deadline ?? now.add(const Duration(days: 10)),
  status: status,
  postedBy: 'a1',
);

const cv = Cv(
  id: 'c1',
  userId: 'u1',
  fileName: 'cv.pdf',
  storagePath: 'resume_files/u1/files/c1_v1.pdf',
  version: 1,
  sizeBytes: 10,
);

const application = JobApplication(
  id: 'j1_u1',
  jobId: 'j1',
  userId: 'u1',
  postedBy: 'a1',
  jobTitle: 'Flutter Developer',
  company: 'Acme',
  applicant: ApplicantSnapshot(name: 'Sam', email: 'u1@example.com'),
  cvPath: 'application_cvs/j1/u1/cv.pdf',
  cvFileName: 'cv.pdf',
  cvVersion: 1,
  status: ApplicationStatus.submitted,
);

Interview makeInterview({DateTime? at, String location = 'HQ', String link = '', InterviewStatus? status}) =>
    Interview(
      applicationId: 'j1_u1',
      jobTitle: 'Flutter Developer',
      company: 'Acme',
      scheduledAt: at ?? now.add(const Duration(days: 3)),
      location: location,
      meetingLink: link,
      status: status ?? InterviewStatus.scheduled,
    );

/// Everything a page needs around it: theme, translations and screen sizing.
Widget wrap(Widget child, {Locale locale = const Locale('en')}) => ScreenUtilInit(
  designSize: const Size(375, 844),
  builder: (_, _) => MaterialApp(
    theme: AppTheme.light,
    locale: locale,
    supportedLocales: AppLocalizations.supportedLocales,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    home: child,
  ),
);
