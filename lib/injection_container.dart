import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobmanagment/core/localization/locale_cubit.dart';
import 'package:jobmanagment/core/services/firestore_files.dart';
import 'package:jobmanagment/core/services/shared_prefs.dart';
import 'package:jobmanagment/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:jobmanagment/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:jobmanagment/features/admin/domain/repositories/admin_repository.dart';
import 'package:jobmanagment/features/admin/domain/usecases/admin_usecases.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/admin_bloc.dart';
import 'package:jobmanagment/features/admin/presentation/bloc/scheduler_bloc.dart';
import 'package:jobmanagment/features/applications/data/datasources/application_remote_datasource.dart';
import 'package:jobmanagment/features/applications/data/repositories/application_repository_impl.dart';
import 'package:jobmanagment/features/applications/domain/repositories/application_repository.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_bloc.dart';
import 'package:jobmanagment/features/applications/presentation/bloc/application_detail_cubit.dart';
import 'package:jobmanagment/features/authentication/data/datasources/auth_remote_datasource.dart';
import 'package:jobmanagment/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:jobmanagment/features/authentication/domain/repositories/auth_repository.dart';
import 'package:jobmanagment/features/authentication/domain/usecases/auth_usecases.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';
import 'package:jobmanagment/features/cv_management/data/datasources/cv_local_datasource.dart';
import 'package:jobmanagment/features/cv_management/data/datasources/cv_remote_datasource.dart';
import 'package:jobmanagment/features/cv_management/data/repositories/cv_repository_impl.dart';
import 'package:jobmanagment/features/cv_management/domain/repositories/cv_repository.dart';
import 'package:jobmanagment/features/cv_management/domain/usecases/cv_usecases.dart';
import 'package:jobmanagment/features/cv_management/presentation/bloc/cv_bloc.dart';
import 'package:jobmanagment/features/jobs/data/datasources/job_remote_datasource.dart';
import 'package:jobmanagment/features/jobs/data/repositories/job_repository_impl.dart';
import 'package:jobmanagment/features/jobs/domain/repositories/job_repository.dart';
import 'package:jobmanagment/features/jobs/domain/usecases/job_usecases.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_bloc.dart';
import 'package:jobmanagment/features/jobs/presentation/bloc/job_detail_cubit.dart';
import 'package:jobmanagment/features/notifications/data/datasources/notification_local_datasource.dart';
import 'package:jobmanagment/features/notifications/data/datasources/reminder_settings_datasource.dart';
import 'package:jobmanagment/features/notifications/data/repositories/notification_repository_impl.dart';
import 'package:jobmanagment/features/notifications/domain/repositories/notification_repository.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/notification_usecases.dart';
import 'package:jobmanagment/features/notifications/domain/usecases/plan_reminders_usecase.dart';
import 'package:jobmanagment/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:jobmanagment/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:jobmanagment/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:jobmanagment/features/profile/domain/repositories/profile_repository.dart';
import 'package:jobmanagment/features/profile/domain/usecases/profile_usecases.dart';
import 'package:jobmanagment/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:jobmanagment/features/saved_jobs/data/datasources/saved_job_remote_datasource.dart';
import 'package:jobmanagment/features/saved_jobs/data/repositories/saved_job_repository_impl.dart';
import 'package:jobmanagment/features/saved_jobs/domain/repositories/saved_job_repository.dart';
import 'package:jobmanagment/features/saved_jobs/domain/usecases/saved_job_usecases.dart';
import 'package:jobmanagment/features/saved_jobs/presentation/bloc/saved_job_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sl = GetIt.instance;

Future<void> initInjection() async {
  // =============================== 1. EXTERNAL SERVICES
  final prefs = await SharedPreferences.getInstance();
  sl
    ..registerLazySingleton(() => SharedPrefs(prefs))
    ..registerLazySingleton(() => FirebaseAuth.instance)
    ..registerLazySingleton(() => FirebaseFirestore.instance)
    ..registerLazySingleton(() => FirestoreFiles(sl()))
    ..registerLazySingleton(FlutterLocalNotificationsPlugin.new)
    ..registerLazySingleton(ImagePicker.new);

  // =============================== 2. DATA SOURCES
  sl
    ..registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSourceImpl(sl(), sl()))
    ..registerLazySingleton<ProfileRemoteDataSource>(() => ProfileRemoteDataSourceImpl(sl(), sl()))
    ..registerLazySingleton<JobRemoteDataSource>(() => JobRemoteDataSourceImpl(sl()))
    ..registerLazySingleton<SavedJobRemoteDataSource>(() => SavedJobRemoteDataSourceImpl(sl()))
    ..registerLazySingleton<CvRemoteDataSource>(() => CvRemoteDataSourceImpl(sl(), sl()))
    ..registerLazySingleton<CvLocalDataSource>(() => const CvLocalDataSourceImpl())
    ..registerLazySingleton<ApplicationRemoteDataSource>(() => ApplicationRemoteDataSourceImpl(sl()))
    ..registerLazySingleton<AdminRemoteDataSource>(() => AdminRemoteDataSourceImpl(sl()))
    ..registerLazySingleton<NotificationLocalDataSource>(() => NotificationLocalDataSourceImpl(sl(), sl()))
    ..registerLazySingleton(() => ReminderSettingsDataSource(sl()));

  // =============================== 3. REPOSITORIES
  sl
    ..registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()))
    ..registerLazySingleton<ProfileRepository>(() => ProfileRepositoryImpl(sl()))
    ..registerLazySingleton<JobRepository>(() => JobRepositoryImpl(sl()))
    ..registerLazySingleton<SavedJobRepository>(() => SavedJobRepositoryImpl(sl(), sl()))
    ..registerLazySingleton<CvRepository>(() => CvRepositoryImpl(sl(), sl()))
    ..registerLazySingleton<ApplicationRepository>(() => ApplicationRepositoryImpl(sl(), sl()))
    ..registerLazySingleton<AdminRepository>(() => AdminRepositoryImpl(sl()))
    ..registerLazySingleton<NotificationRepository>(() => NotificationRepositoryImpl(sl(), sl()));

  // =============================== 4. USE CASES
  sl
    ..registerLazySingleton(() => WatchUserUseCase(sl()))
    ..registerLazySingleton(() => SignInUseCase(sl()))
    ..registerLazySingleton(() => SignUpUseCase(sl()))
    ..registerLazySingleton(() => SendEmailVerificationUseCase(sl()))
    ..registerLazySingleton(() => RefreshUserUseCase(sl()))
    ..registerLazySingleton(() => SendPasswordResetUseCase(sl()))
    ..registerLazySingleton(() => SignOutUseCase(sl()))
    ..registerLazySingleton(() => GetProfileUseCase(sl()))
    ..registerLazySingleton(() => UpdateProfileUseCase(sl()))
    ..registerLazySingleton(() => ChangePhotoUseCase(sl()))
    ..registerLazySingleton(() => GetPublishedJobsUseCase(sl()))
    ..registerLazySingleton(() => GetAdminJobsUseCase(sl()))
    ..registerLazySingleton(() => GetJobUseCase(sl()))
    ..registerLazySingleton(() => SaveJobUseCase(sl()))
    ..registerLazySingleton(() => ChangeJobStatusUseCase(sl()))
    ..registerLazySingleton(() => GetSavedJobsUseCase(sl()))
    ..registerLazySingleton(() => SaveBookmarkUseCase(sl()))
    ..registerLazySingleton(() => RemoveBookmarkUseCase(sl()))
    ..registerLazySingleton(() => SetJobReminderUseCase(sl()))
    ..registerLazySingleton(() => GetCvsUseCase(sl()))
    ..registerLazySingleton(() => const ValidateCvUseCase())
    ..registerLazySingleton(() => PickAndUploadCvUseCase(sl(), sl()))
    ..registerLazySingleton(() => DeleteCvUseCase(sl()))
    ..registerLazySingleton(() => DownloadCvUseCase(sl()))
    ..registerLazySingleton(() => SubmitApplicationUseCase(sl(), sl()))
    ..registerLazySingleton(() => GetMyApplicationsUseCase(sl()))
    ..registerLazySingleton(() => GetApplicantsUseCase(sl()))
    ..registerLazySingleton(() => GetApplicationDetailsUseCase(sl()))
    ..registerLazySingleton(() => HasAppliedUseCase(sl()))
    ..registerLazySingleton(() => UpdateApplicationStatusUseCase(sl()))
    ..registerLazySingleton(() => ScheduleInterviewUseCase(sl()))
    ..registerLazySingleton(() => CancelInterviewUseCase(sl()))
    ..registerLazySingleton(() => GetDashboardStatsUseCase(sl()))
    ..registerLazySingleton(() => const PlanRemindersUseCase())
    ..registerLazySingleton(() => InitializeNotificationsUseCase(sl()))
    ..registerLazySingleton(() => ScheduleNotificationUseCase(sl(), sl(), sl(), sl()))
    ..registerLazySingleton(() => CancelJobRemindersUseCase(sl()))
    ..registerLazySingleton(() => CancelAllRemindersUseCase(sl()))
    ..registerLazySingleton(() => GetPendingRemindersUseCase(sl()))
    ..registerLazySingleton(() => ReminderSettingsUseCase(sl()))
    ..registerLazySingleton(() => ReminderPermissionUseCase(sl()));

  // =============================== 5. BLOCS
  // Session-wide blocs are created once in App; the others once per screen.
  sl
    ..registerFactory(() => LocaleCubit(sl()))
    ..registerFactory(
      () => AuthBloc(
        watchUser: sl(),
        signIn: sl(),
        signUp: sl(),
        sendVerification: sl(),
        refreshUser: sl(),
        sendPasswordReset: sl(),
        signOut: sl(),
      ),
    )
    ..registerFactory(() => ProfileBloc(getProfile: sl(), updateProfile: sl(), changePhoto: sl()))
    ..registerFactory(
      () => JobBloc(getPublishedJobs: sl(), getAdminJobs: sl(), saveJob: sl(), changeStatus: sl()),
    )
    ..registerFactory(() => JobDetailCubit(sl(), sl()))
    ..registerFactory(
      () => SavedJobBloc(getSavedJobs: sl(), saveBookmark: sl(), removeBookmark: sl(), setReminder: sl()),
    )
    ..registerFactory(() => CvBloc(getCvs: sl(), uploadCv: sl(), deleteCv: sl(), downloadCv: sl()))
    ..registerFactory(() => ApplicationBloc(getMyApplications: sl(), submitApplication: sl()))
    ..registerFactory(() => ApplicationDetailCubit(sl()))
    ..registerFactory(() => AdminBloc(getStats: sl(), getApplicants: sl(), updateStatus: sl()))
    ..registerFactory(() => SchedulerBloc(schedule: sl(), cancel: sl()))
    ..registerFactory(
      () => NotificationBloc(
        initialize: sl(),
        schedule: sl(),
        cancelJob: sl(),
        cancelAll: sl(),
        getPending: sl(),
        settings: sl(),
        permission: sl(),
      ),
    );
}
