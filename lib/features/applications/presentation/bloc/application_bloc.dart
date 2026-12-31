import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';

part 'application_bloc.freezed.dart';
part 'application_event.dart';
part 'application_state.dart';

class ApplicationBloc extends Bloc<ApplicationEvent, ApplicationState> {
  ApplicationBloc({
    required GetMyApplicationsUseCase getMyApplications,
    required SubmitApplicationUseCase submitApplication,
  }) : super(const ApplicationState()) {
    on<ApplicationLoadRequested>((event, emit) async {
      emit(
        (state.uid == event.uid ? state : ApplicationState(uid: event.uid)).copyWith(
          status: ViewStatus.loading,
          failure: null,
        ),
      );
      final result = await getMyApplications(event.uid);
      if (state.uid != event.uid) return; // signed out meanwhile
      result.fold(
        (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
        (page) => emit(
          state.copyWith(
            status: page.items.isEmpty ? ViewStatus.empty : ViewStatus.success,
            items: page.items,
            cursor: page.cursor,
            hasMore: page.hasMore,
          ),
        ),
      );
    }, transformer: restartable());

    on<ApplicationNextPageRequested>((_, emit) async {
      final uid = state.uid;
      final cursor = state.cursor;
      if (uid == null || !state.hasMore || state.status == ViewStatus.loading) return;
      emit(state.copyWith(loadingMore: true, failure: null));
      final result = await getMyApplications(uid, cursor: cursor);
      if (state.uid != uid || state.cursor != cursor) {
        return emit(state.copyWith(loadingMore: false)); // refreshed meanwhile
      }
      result.fold(
        (f) => emit(state.copyWith(loadingMore: false, failure: f)),
        (page) => emit(
          state.copyWith(
            loadingMore: false,
            items: [...state.items, ...page.items],
            cursor: page.cursor,
            hasMore: page.hasMore,
          ),
        ),
      );
    }, transformer: droppable());

    // Droppable: a double tap cannot start two submissions.
    on<ApplicationSubmitted>((event, emit) async {
      final uid = event.user.uid;
      // Claim the state for this user first, so the reload below keeps the submit result.
      emit(
        (state.uid == uid ? state : ApplicationState(uid: uid)).copyWith(
          submitStatus: ViewStatus.loading,
          submitFailure: null,
          submitted: null,
        ),
      );
      final result = await submitApplication(
        user: event.user,
        job: event.job,
        cv: event.cv,
        coverLetter: event.coverLetter,
      );
      result.fold((f) => emit(state.copyWith(submitStatus: ViewStatus.failure, submitFailure: f)), (
        application,
      ) {
        emit(state.copyWith(submitStatus: ViewStatus.success, submitted: application));
        add(ApplicationEvent.loadRequested(uid));
      });
    }, transformer: droppable());

    on<ApplicationCleared>((_, emit) => emit(const ApplicationState()));
  }
}
