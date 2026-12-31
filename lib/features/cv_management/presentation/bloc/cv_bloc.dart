import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/cv_management/domain/entities/cv.dart';
import 'package:jobmanagment/features/cv_management/domain/usecases/cv_usecases.dart';

part 'cv_bloc.freezed.dart';
part 'cv_event.dart';
part 'cv_state.dart';

class CvBloc extends Bloc<CvEvent, CvState> {
  CvBloc({
    required GetCvsUseCase getCvs,
    required PickAndUploadCvUseCase uploadCv,
    required DeleteCvUseCase deleteCv,
    required DownloadCvUseCase downloadCv,
  }) : super(const CvState()) {
    on<CvLoadRequested>((event, emit) async {
      emit(state.copyWith(status: ViewStatus.loading, uid: event.uid, failure: null, notice: null));
      (await getCvs(event.uid)).fold(
        (f) => emit(state.copyWith(status: ViewStatus.failure, failure: f)),
        (cvs) => _show(emit, cvs, null),
      );
    });
    on<CvUploadRequested>((event, emit) async {
      final uid = state.uid;
      if (uid == null) return;
      _busy(emit);
      (await uploadCv(uid, replacing: event.replacing)).fold(
        (f) => _fail(emit, f),
        (cv) => cv == null
            ? emit(state.copyWith(busy: false))
            : _show(emit, [cv, ...state.cvs.where((c) => c.id != cv.id)], CvNotice.uploaded),
      );
    }, transformer: droppable());
    on<CvDeleteRequested>((event, emit) async {
      _busy(emit);
      (await deleteCv(event.cv)).fold(
        (f) => _fail(emit, f),
        (_) => _show(emit, state.cvs.where((c) => c.id != event.cv.id).toList(), CvNotice.deleted),
      );
    }, transformer: droppable());
    on<CvDownloadRequested>((event, emit) async {
      _busy(emit);
      (await downloadCv(storagePath: event.storagePath, fileName: event.fileName)).fold(
        (f) => _fail(emit, f),
        (saved) => emit(state.copyWith(busy: false, notice: saved ? CvNotice.downloaded : null)),
      );
    }, transformer: droppable());
  }

  void _busy(Emitter<CvState> emit) => emit(state.copyWith(busy: true, failure: null, notice: null));

  void _fail(Emitter<CvState> emit, Failure failure) => emit(state.copyWith(busy: false, failure: failure));

  void _show(Emitter<CvState> emit, List<Cv> cvs, CvNotice? notice) => emit(
    state.copyWith(
      status: cvs.isEmpty ? ViewStatus.empty : ViewStatus.success,
      cvs: cvs,
      busy: false,
      notice: notice,
    ),
  );
}
