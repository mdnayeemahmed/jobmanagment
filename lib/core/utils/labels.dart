import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/core/theme/app_colors.dart';
import 'package:jobmanagment/features/applications/domain/entities/job_application.dart';
import 'package:jobmanagment/features/jobs/domain/entities/job.dart';
import 'package:jobmanagment/features/notifications/domain/entities/reminder.dart';
import 'package:jobmanagment/l10n/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

/// Localized text and colours for domain values, in one place.
extension FailureLabel on Failure {
  String message(AppLocalizations l) => switch (code) {
    FailureCode.network => l.errNetwork,
    FailureCode.permissionDenied => l.errPermission,
    FailureCode.notFound => l.errNotFound,
    FailureCode.quotaReached => l.errQuotaReached,
    FailureCode.unknown => l.errUnknown,
    FailureCode.invalidCredentials => l.errInvalidCredentials,
    FailureCode.emailInUse => l.errEmailInUse,
    FailureCode.weakPassword => l.errPasswordMin,
    FailureCode.invalidEmail => l.errEmailInvalid,
    FailureCode.tooManyRequests => l.errTooManyRequests,
    FailureCode.userDisabled => l.errUserDisabled,
    FailureCode.sessionExpired => l.errSessionExpired,
    FailureCode.invalidInput => l.errInvalidInput,
    FailureCode.jobClosed => l.errJobClosed,
    FailureCode.alreadyApplied => l.errAlreadyApplied,
    FailureCode.emailNotVerified => l.errEmailNotVerified,
    FailureCode.cvRequired => l.errCvRequired,
    FailureCode.cvUnsupportedType => l.errCvType,
    FailureCode.cvTooLarge => l.errCvTooLarge,
    FailureCode.cvEmpty => l.errCvEmpty,
    FailureCode.imageTooLarge => l.errImageTooLarge,
    FailureCode.interviewInPast => l.errInterviewInPast,
    FailureCode.interviewPlaceRequired => l.errInterviewPlace,
    FailureCode.deadlineInPast => l.errDeadlineInPast,
    FailureCode.deadlineBeforeOpening => l.errDeadlineBeforeOpening,
    FailureCode.notificationsDenied => l.errNotificationsDenied,
  };
}

extension JobTypeLabel on JobType {
  String label(AppLocalizations l) => switch (this) {
    JobType.fullTime => l.typeFullTime,
    JobType.partTime => l.typePartTime,
    JobType.contract => l.typeContract,
    JobType.internship => l.typeInternship,
    JobType.remote => l.typeRemote,
  };
}

extension JobCategoryLabel on JobCategory {
  String label(AppLocalizations l) => switch (this) {
    JobCategory.engineering => l.catEngineering,
    JobCategory.design => l.catDesign,
    JobCategory.marketing => l.catMarketing,
    JobCategory.finance => l.catFinance,
    JobCategory.sales => l.catSales,
    JobCategory.humanResources => l.catHumanResources,
    JobCategory.education => l.catEducation,
    JobCategory.healthcare => l.catHealthcare,
    JobCategory.other => l.catOther,
  };
}

extension JobStatusLabel on JobStatus {
  String label(AppLocalizations l) => switch (this) {
    JobStatus.draft => l.statusDraft,
    JobStatus.published => l.statusPublished,
    JobStatus.closed => l.statusClosed,
    JobStatus.archived => l.statusArchived,
  };

  Color get tint => switch (this) {
    JobStatus.draft => AppColor.warning,
    JobStatus.published => AppColor.success,
    JobStatus.closed => AppColor.error,
    JobStatus.archived => AppColor.neutral,
  };
}

extension ApplicationStatusLabel on ApplicationStatus {
  String label(AppLocalizations l) => switch (this) {
    ApplicationStatus.submitted => l.appSubmitted,
    ApplicationStatus.underReview => l.appUnderReview,
    ApplicationStatus.shortlisted => l.appShortlisted,
    ApplicationStatus.interviewScheduled => l.appInterviewScheduled,
    ApplicationStatus.selected => l.appSelected,
    ApplicationStatus.rejected => l.appRejected,
  };

  Color get tint => switch (this) {
    ApplicationStatus.submitted => AppColor.neutral,
    ApplicationStatus.underReview => AppColor.warning,
    ApplicationStatus.shortlisted => AppColor.info,
    ApplicationStatus.interviewScheduled => AppColor.violet,
    ApplicationStatus.selected => AppColor.success,
    ApplicationStatus.rejected => AppColor.error,
  };
}

extension ReminderKindLabel on ReminderKind {
  String label(AppLocalizations l) => switch (this) {
    ReminderKind.deadline72h => l.kindDeadline72h,
    ReminderKind.deadline24h => l.kindDeadline24h,
    ReminderKind.deadline1h => l.kindDeadline1h,
    ReminderKind.interview24h => l.kindInterview24h,
    ReminderKind.interview30m => l.kindInterview30m,
  };
}
