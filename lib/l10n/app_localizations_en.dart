// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Job Management';

  @override
  String get retry => 'Try again';

  @override
  String get refresh => 'Refresh';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get all => 'All';

  @override
  String get any => 'Any';

  @override
  String get clear => 'Clear';

  @override
  String get open => 'Open';

  @override
  String get allow => 'Allow';

  @override
  String get save => 'Save job';

  @override
  String get unsave => 'Remove from saved';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get notSet => 'Not set';

  @override
  String get download => 'Download';

  @override
  String get replace => 'Replace';

  @override
  String get status => 'Status';

  @override
  String get language => 'Language';

  @override
  String get logout => 'Log out';

  @override
  String get logoutMessage =>
      'Your reminders on this device will be cancelled.';

  @override
  String get administrator => 'Administrator';

  @override
  String get navJobs => 'Jobs';

  @override
  String get navSaved => 'Saved';

  @override
  String get navApplications => 'Applications';

  @override
  String get navProfile => 'Profile';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navApplicants => 'Applicants';

  @override
  String get navAccount => 'Account';

  @override
  String get loginTitle => 'Welcome back';

  @override
  String get loginSubtitle => 'Log in to find jobs or manage your postings.';

  @override
  String get login => 'Log in';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get noAccount => 'New here? Create an account';

  @override
  String get haveAccount => 'Already have an account? Log in';

  @override
  String get registerTitle => 'Create your account';

  @override
  String get registerSubtitle => 'Apply for jobs and track every application.';

  @override
  String get register => 'Create account';

  @override
  String get fullName => 'Full name';

  @override
  String get resetTitle => 'Reset your password';

  @override
  String get resetSubtitle =>
      'We will email you a link to choose a new password.';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get resetSent =>
      'If that address has an account, a reset link is on its way.';

  @override
  String get verifyTitle => 'Verify your email';

  @override
  String verifySubtitle(String email) {
    return 'We sent a link to $email. Open it, then come back here.';
  }

  @override
  String get verifiedContinue => 'I have verified my email';

  @override
  String get resendEmail => 'Send the email again';

  @override
  String get verificationSent => 'Verification email sent.';

  @override
  String get stillUnverified => 'Your email is not verified yet.';

  @override
  String get findJobs => 'Find jobs';

  @override
  String get searchHint => 'Title, company or keyword';

  @override
  String get filters => 'Filters';

  @override
  String get applyFilters => 'Show jobs';

  @override
  String get city => 'City';

  @override
  String get cityHint => 'For example Dhaka';

  @override
  String get category => 'Category';

  @override
  String get jobType => 'Job type';

  @override
  String get minSalary => 'Minimum salary (BDT per month)';

  @override
  String get noJobs => 'No open jobs match your search.';

  @override
  String get expired => 'Expired';

  @override
  String salaryRange(String min, String max) {
    return 'BDT $min - $max per month';
  }

  @override
  String deadlineAt(String date) {
    return 'Deadline: $date';
  }

  @override
  String opensAt(String date) {
    return 'Opens: $date';
  }

  @override
  String vacancyCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString vacancies',
      one: '1 vacancy',
    );
    return '$_temp0';
  }

  @override
  String get jobDetails => 'Job details';

  @override
  String get description => 'Description';

  @override
  String get requirements => 'Requirements';

  @override
  String get qualifications => 'Qualifications';

  @override
  String get qualificationsHint => 'BSc in CSE, 2022';

  @override
  String get experience => 'Experience';

  @override
  String get applyNow => 'Apply now';

  @override
  String get alreadyApplied => 'You have applied';

  @override
  String get applicationsClosed => 'Applications closed';

  @override
  String get notOpenYet => 'Not open yet';

  @override
  String get savedJobs => 'Saved jobs';

  @override
  String get noSavedJobs => 'Jobs you save appear here.';

  @override
  String get jobSaved => 'Job saved. We will remind you before the deadline.';

  @override
  String get jobSavedNoReminders => 'Job saved. Reminders are off.';

  @override
  String get turnOn => 'Turn on';

  @override
  String get jobUnavailable => 'This job is no longer available';

  @override
  String get remindDeadline => 'Remind me before the deadline';

  @override
  String get myCvs => 'My CVs';

  @override
  String get uploadCv => 'Upload CV';

  @override
  String get uploading => 'Uploading...';

  @override
  String get cvRules => 'PDF or DOCX, up to 5 MB. Only you can see this list.';

  @override
  String get noCvs => 'Upload a CV to apply for jobs.';

  @override
  String cvMeta(int version, String size) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Version $versionString, $size KB';
  }

  @override
  String get cvUploaded => 'CV uploaded.';

  @override
  String get cvDeleted => 'CV deleted.';

  @override
  String get cvDownloaded => 'CV saved to your device.';

  @override
  String get deleteCvTitle => 'Delete this CV?';

  @override
  String get deleteCvMessage =>
      'Applications you already sent keep their own copy.';

  @override
  String get applyForJob => 'Apply';

  @override
  String get chooseCv => 'Choose a CV';

  @override
  String get cvFrozen =>
      'A copy of this file is sent. Later changes to your CV do not affect it.';

  @override
  String get coverLetter => 'Cover letter';

  @override
  String get coverLetterOptional => 'Cover letter (optional)';

  @override
  String get submitApplication => 'Submit application';

  @override
  String get applicationSent => 'Application sent';

  @override
  String applicationSentMessage(String job) {
    return 'Your application for $job was submitted.';
  }

  @override
  String get viewApplications => 'View my applications';

  @override
  String get myApplications => 'My applications';

  @override
  String get noApplications => 'You have not applied for any jobs yet.';

  @override
  String appliedAt(String date) {
    return 'Applied $date';
  }

  @override
  String get applicationDetails => 'Application';

  @override
  String submittedCv(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'Submitted CV, version $versionString';
  }

  @override
  String get viewJob => 'View job';

  @override
  String get interview => 'Interview';

  @override
  String get interviewCancelled => 'Interview cancelled';

  @override
  String get joinMeeting => 'Join meeting';

  @override
  String get openLink => 'Open this link?';

  @override
  String profileCompletion(String percent) {
    return 'Profile $percent complete';
  }

  @override
  String get skills => 'Skills';

  @override
  String get workExperience => 'Work experience';

  @override
  String get workExperienceHint => 'Developer, Acme, 2021-2024';

  @override
  String get certifications => 'Certifications';

  @override
  String get phone => 'Phone';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get changePhoto => 'Change photo';

  @override
  String get profileSaved => 'Profile saved.';

  @override
  String get reminderSettings => 'Reminders';

  @override
  String get enableReminders => 'Reminders on this device';

  @override
  String get enableRemindersHint => 'Before saved job deadlines and interviews';

  @override
  String get inexactWarning =>
      'Reminders may arrive a little late. Allow exact alarms to fix this.';

  @override
  String get openSettings => 'Settings';

  @override
  String get scheduledReminders => 'Scheduled';

  @override
  String get noScheduledReminders => 'No reminders are scheduled.';

  @override
  String get kindDeadline72h => '72 hours before a deadline';

  @override
  String get kindDeadline24h => '24 hours before a deadline';

  @override
  String get kindDeadline1h => '1 hour before a deadline';

  @override
  String get kindInterview24h => '24 hours before an interview';

  @override
  String get kindInterview30m => '30 minutes before an interview';

  @override
  String get reminderChannelName => 'Reminders';

  @override
  String get reminderChannelDescription => 'Job deadlines and interviews';

  @override
  String get reminderDeadlineTitle => 'Application deadline';

  @override
  String get reminderInterviewTitle => 'Upcoming interview';

  @override
  String reminderDeadlineBody(String job, String when) {
    return '$job closes $when';
  }

  @override
  String reminderInterviewBody(String job, String when) {
    return '$job: $when';
  }

  @override
  String get publishedJobs => 'Published jobs';

  @override
  String get openJobs => 'Open jobs';

  @override
  String get applications => 'Applications';

  @override
  String get shortlisted => 'Shortlisted';

  @override
  String get reports => 'Reports';

  @override
  String get applicationsByStatus => 'Applications by status';

  @override
  String get manageJobs => 'Manage jobs';

  @override
  String get createJob => 'Create job';

  @override
  String get editJob => 'Edit job';

  @override
  String get noAdminJobs => 'No jobs here yet.';

  @override
  String get jobTitle => 'Job title';

  @override
  String get company => 'Company';

  @override
  String get salaryFrom => 'Salary from (BDT)';

  @override
  String get salaryTo => 'Salary to (BDT)';

  @override
  String get vacancies => 'Vacancies';

  @override
  String get openingDate => 'Opening date';

  @override
  String get deadline => 'Deadline';

  @override
  String get publish => 'Publish';

  @override
  String get saveDraft => 'Save as draft';

  @override
  String get closeJob => 'Close';

  @override
  String get archive => 'Archive';

  @override
  String get jobUpdated => 'Job saved.';

  @override
  String changeJobStatusMessage(String job, String status) {
    return 'Change $job to $status?';
  }

  @override
  String get noApplicants => 'No applicants here yet.';

  @override
  String get applicantDetails => 'Applicant';

  @override
  String get updateStatus => 'Update status';

  @override
  String updateStatusMessage(String name, String status) {
    return 'Change $name to $status? The applicant will see this.';
  }

  @override
  String get applicationUpdated => 'Application updated.';

  @override
  String get scheduleInterview => 'Schedule interview';

  @override
  String get reschedule => 'Reschedule';

  @override
  String get cancelInterview => 'Cancel interview';

  @override
  String get cancelInterviewMessage =>
      'The application goes back to Shortlisted.';

  @override
  String get interviewTime => 'Date and time';

  @override
  String get interviewLocation => 'Location';

  @override
  String get meetingLink => 'Meeting link';

  @override
  String get instructions => 'Instructions';

  @override
  String get saveInterview => 'Save interview';

  @override
  String get interviewSaved => 'Interview scheduled.';

  @override
  String get typeFullTime => 'Full time';

  @override
  String get typePartTime => 'Part time';

  @override
  String get typeContract => 'Contract';

  @override
  String get typeInternship => 'Internship';

  @override
  String get typeRemote => 'Remote';

  @override
  String get catEngineering => 'Engineering';

  @override
  String get catDesign => 'Design';

  @override
  String get catMarketing => 'Marketing';

  @override
  String get catFinance => 'Finance';

  @override
  String get catSales => 'Sales';

  @override
  String get catHumanResources => 'Human resources';

  @override
  String get catEducation => 'Education';

  @override
  String get catHealthcare => 'Healthcare';

  @override
  String get catOther => 'Other';

  @override
  String get statusDraft => 'Draft';

  @override
  String get statusPublished => 'Published';

  @override
  String get statusClosed => 'Closed';

  @override
  String get statusArchived => 'Archived';

  @override
  String get appSubmitted => 'Submitted';

  @override
  String get appUnderReview => 'Under review';

  @override
  String get appShortlisted => 'Shortlisted';

  @override
  String get appInterviewScheduled => 'Interview scheduled';

  @override
  String get appSelected => 'Selected';

  @override
  String get appRejected => 'Rejected';

  @override
  String get errRequired => 'This field is required.';

  @override
  String get errEmailInvalid => 'Enter a valid email address.';

  @override
  String get errPasswordMin => 'Use at least 8 characters.';

  @override
  String get errPasswordNotMatch => 'The passwords do not match.';

  @override
  String get errPhoneInvalid => 'Enter a valid phone number.';

  @override
  String errNumberMin(int min) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String minString = minNumberFormat.format(min);

    return 'Enter $minString or more.';
  }

  @override
  String get errLinkInvalid => 'Use a link that starts with https://';

  @override
  String get errNetwork => 'No connection. Check your internet and try again.';

  @override
  String get errPermission => 'You do not have access to this.';

  @override
  String get errNotFound => 'This is no longer available.';

  @override
  String get errUnknown => 'Something went wrong. Try again.';

  @override
  String get errInvalidCredentials => 'The email or password is incorrect.';

  @override
  String get errEmailInUse => 'An account with this email already exists.';

  @override
  String get errQuotaReached =>
      'The service has reached its daily limit. Try again tomorrow.';

  @override
  String get errTooManyRequests =>
      'Too many attempts. Wait a moment and try again.';

  @override
  String get errUserDisabled => 'This account has been disabled.';

  @override
  String get errSessionExpired => 'Your session has expired. Log in again.';

  @override
  String get errInvalidInput => 'Fill in every required field correctly.';

  @override
  String get errJobClosed => 'This job no longer accepts applications.';

  @override
  String get errAlreadyApplied => 'You have already applied for this job.';

  @override
  String get errEmailNotVerified => 'Verify your email before applying.';

  @override
  String get errCvRequired => 'Choose a CV first.';

  @override
  String get errCvType => 'Choose a PDF or DOCX file.';

  @override
  String get errCvTooLarge => 'The file is larger than 5 MB.';

  @override
  String get errCvEmpty => 'The file is empty.';

  @override
  String get errImageTooLarge => 'This photo is too large. Choose another one.';

  @override
  String get errInterviewInPast => 'Choose an interview time in the future.';

  @override
  String get errInterviewPlace => 'Add a location or a meeting link.';

  @override
  String get errDeadlineInPast =>
      'Choose a deadline in the future before publishing.';

  @override
  String get errDeadlineBeforeOpening =>
      'The deadline must be after the opening date.';

  @override
  String get errNotificationsDenied =>
      'Notifications are blocked for this app.';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String hello(String name) {
    return 'Hello, $name';
  }

  @override
  String get homeHeadline => 'Take the next step';

  @override
  String get dashboardHeadline => 'Your hiring at a glance';

  @override
  String daysLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String hoursLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString hours left',
      one: '1 hour left',
    );
    return '$_temp0';
  }

  @override
  String get closingSoon => 'Closes within the hour';

  @override
  String get progress => 'Your progress';

  @override
  String get decision => 'Decision';

  @override
  String get pipeline => 'Hiring pipeline';

  @override
  String get seeAll => 'See all';
}
