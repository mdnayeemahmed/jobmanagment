part of 'application_bloc.dart';

@freezed
sealed class ApplicationEvent with _$ApplicationEvent {
  const factory ApplicationEvent.loadRequested(String uid) = ApplicationLoadRequested;
  const factory ApplicationEvent.nextPageRequested() = ApplicationNextPageRequested;
  const factory ApplicationEvent.submitted({
    required AppUser user,
    required Job job,
    required Cv? cv,
    @Default('') String coverLetter,
  }) = ApplicationSubmitted;
  const factory ApplicationEvent.cleared() = ApplicationCleared;
}
