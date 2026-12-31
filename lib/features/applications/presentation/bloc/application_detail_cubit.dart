import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/applications/domain/entities/interview.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/applications/domain/usecases/application_usecases.dart';

part 'application_detail_cubit.freezed.dart';

@freezed
abstract class ApplicationDetailState with _$ApplicationDetailState {
  const factory ApplicationDetailState({
    @Default(ViewStatus.initial) ViewStatus status,
    JobApplication? application,
    Interview? interview,
    Failure? failure,
  }) = _ApplicationDetailState;
}

class ApplicationDetailCubit extends Cubit<ApplicationDetailState> {
  ApplicationDetailCubit(this._getDetails) : super(const ApplicationDetailState());
  final GetApplicationDetailsUseCase _getDetails;

  Future<void> load(String id) async {
    emit(state.copyWith(status: ViewStatus.loading, failure: null));
    final result = await _getDetails(id);
    if (isClosed) return;
    result.fold(
      (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
      (details) => emit(
        ApplicationDetailState(status: ViewStatus.success, application: details.$1, interview: details.$2),
      ),
    );
  }
}
