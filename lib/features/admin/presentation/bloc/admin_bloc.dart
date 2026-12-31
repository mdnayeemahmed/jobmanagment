import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/admin/domain/entities/dashboard_stats.dart';
import 'package:jobmanagment/features/admin/domain/usecases/admin_usecases.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';

part 'admin_bloc.freezed.dart';
part 'admin_event.dart';
part 'admin_state.dart';

class AdminBloc extends Bloc<AdminEvent, AdminState> {
  AdminBloc({
    required GetDashboardStatsUseCase getStats,
    required GetApplicantsUseCase getApplicants,
    required UpdateApplicationStatusUseCase updateStatus,
  }) : super(const AdminState()) {
    on<AdminDashboardRequested>((event, emit) async {
      emit(state.copyWith(dashboardStatus: ViewStatus.loading, dashboardFailure: null));
      (await getStats(event.adminId)).fold(
        (f) => emit(state.copyWith(dashboardStatus: ViewStatus.failure, dashboardFailure: f)),
        (stats) => emit(state.copyWith(dashboardStatus: ViewStatus.success, stats: stats)),
      );
    }, transformer: restartable());

    on<AdminApplicantsRequested>((event, emit) async {
      emit(
        state.copyWith(
          status: ViewStatus.loading,
          adminId: event.adminId,
          jobId: event.jobId,
          statusFilter: event.status,
          failure: null,
        ),
      );
      final result = await getApplicants(event.adminId, jobId: event.jobId, status: event.status);
      if (emit.isDone) return; // replaced by a newer request
      result.fold(
        (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
        (page) => emit(
          state.copyWith(
            status: page.items.isEmpty ? ViewStatus.empty : ViewStatus.success,
            applicants: page.items,
            cursor: page.cursor,
            hasMore: page.hasMore,
          ),
        ),
      );
    }, transformer: restartable());

    on<AdminNextApplicantsRequested>((_, emit) async {
      final adminId = state.adminId;
      final cursor = state.cursor;
      if (adminId == null || !state.hasMore || state.status == ViewStatus.loading) return;
      emit(state.copyWith(loadingMore: true, failure: null));
      final result = await getApplicants(
        adminId,
        jobId: state.jobId,
        status: state.statusFilter,
        cursor: cursor,
      );
      if (state.cursor != cursor || state.status == ViewStatus.loading) {
        return emit(state.copyWith(loadingMore: false)); // list was reloaded meanwhile
      }
      result.fold(
        (f) => emit(state.copyWith(loadingMore: false, failure: f)),
        (page) => emit(
          state.copyWith(
            loadingMore: false,
            applicants: [...state.applicants, ...page.items],
            cursor: page.cursor,
            hasMore: page.hasMore,
          ),
        ),
      );
    }, transformer: droppable());

    on<AdminStatusUpdateRequested>((event, emit) async {
      emit(state.copyWith(actionStatus: ViewStatus.loading, actionFailure: null));
      (await updateStatus(event.application, event.status)).fold(
        (f) => emit(state.copyWith(actionStatus: ViewStatus.failure, actionFailure: f)),
        (_) => emit(state.copyWith(actionStatus: ViewStatus.success)),
      );
    }, transformer: droppable());
  }
}
