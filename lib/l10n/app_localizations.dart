import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Job Management'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @any.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get any;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get open;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save job'**
  String get save;

  /// No description provided for @unsave.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get unsave;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @replace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutMessage.
  ///
  /// In en, this message translates to:
  /// **'Your reminders on this device will be cancelled.'**
  String get logoutMessage;

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @navJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs'**
  String get navJobs;

  /// No description provided for @navSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get navSaved;

  /// No description provided for @navApplications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get navApplications;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navApplicants.
  ///
  /// In en, this message translates to:
  /// **'Applicants'**
  String get navApplicants;

  /// No description provided for @navAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get navAccount;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginTitle;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to find jobs or manage your postings.'**
  String get loginSubtitle;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get login;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get haveAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get registerTitle;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Apply for jobs and track every application.'**
  String get registerSubtitle;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get register;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetTitle;

  /// No description provided for @resetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We will email you a link to choose a new password.'**
  String get resetSubtitle;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @resetSent.
  ///
  /// In en, this message translates to:
  /// **'If that address has an account, a reset link is on its way.'**
  String get resetSent;

  /// No description provided for @verifyTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get verifyTitle;

  /// No description provided for @verifySubtitle.
  ///
  /// In en, this message translates to:
  /// **'We sent a link to {email}. Open it, then come back here.'**
  String verifySubtitle(String email);

  /// No description provided for @verifiedContinue.
  ///
  /// In en, this message translates to:
  /// **'I have verified my email'**
  String get verifiedContinue;

  /// No description provided for @resendEmail.
  ///
  /// In en, this message translates to:
  /// **'Send the email again'**
  String get resendEmail;

  /// No description provided for @verificationSent.
  ///
  /// In en, this message translates to:
  /// **'Verification email sent.'**
  String get verificationSent;

  /// No description provided for @stillUnverified.
  ///
  /// In en, this message translates to:
  /// **'Your email is not verified yet.'**
  String get stillUnverified;

  /// No description provided for @findJobs.
  ///
  /// In en, this message translates to:
  /// **'Find jobs'**
  String get findJobs;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Title, company or keyword'**
  String get searchHint;

  /// No description provided for @filters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filters;

  /// No description provided for @applyFilters.
  ///
  /// In en, this message translates to:
  /// **'Show jobs'**
  String get applyFilters;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'For example Dhaka'**
  String get cityHint;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @jobType.
  ///
  /// In en, this message translates to:
  /// **'Job type'**
  String get jobType;

  /// No description provided for @minSalary.
  ///
  /// In en, this message translates to:
  /// **'Minimum salary (BDT per month)'**
  String get minSalary;

  /// No description provided for @noJobs.
  ///
  /// In en, this message translates to:
  /// **'No open jobs match your search.'**
  String get noJobs;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @salaryRange.
  ///
  /// In en, this message translates to:
  /// **'BDT {min} - {max} per month'**
  String salaryRange(String min, String max);

  /// No description provided for @deadlineAt.
  ///
  /// In en, this message translates to:
  /// **'Deadline: {date}'**
  String deadlineAt(String date);

  /// No description provided for @opensAt.
  ///
  /// In en, this message translates to:
  /// **'Opens: {date}'**
  String opensAt(String date);

  /// No description provided for @vacancyCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 vacancy} other{{count} vacancies}}'**
  String vacancyCount(int count);

  /// No description provided for @jobDetails.
  ///
  /// In en, this message translates to:
  /// **'Job details'**
  String get jobDetails;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @requirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get requirements;

  /// No description provided for @qualifications.
  ///
  /// In en, this message translates to:
  /// **'Qualifications'**
  String get qualifications;

  /// No description provided for @qualificationsHint.
  ///
  /// In en, this message translates to:
  /// **'BSc in CSE, 2022'**
  String get qualificationsHint;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @applyNow.
  ///
  /// In en, this message translates to:
  /// **'Apply now'**
  String get applyNow;

  /// No description provided for @alreadyApplied.
  ///
  /// In en, this message translates to:
  /// **'You have applied'**
  String get alreadyApplied;

  /// No description provided for @applicationsClosed.
  ///
  /// In en, this message translates to:
  /// **'Applications closed'**
  String get applicationsClosed;

  /// No description provided for @notOpenYet.
  ///
  /// In en, this message translates to:
  /// **'Not open yet'**
  String get notOpenYet;

  /// No description provided for @savedJobs.
  ///
  /// In en, this message translates to:
  /// **'Saved jobs'**
  String get savedJobs;

  /// No description provided for @noSavedJobs.
  ///
  /// In en, this message translates to:
  /// **'Jobs you save appear here.'**
  String get noSavedJobs;

  /// No description provided for @jobSaved.
  ///
  /// In en, this message translates to:
  /// **'Job saved. We will remind you before the deadline.'**
  String get jobSaved;

  /// No description provided for @jobSavedNoReminders.
  ///
  /// In en, this message translates to:
  /// **'Job saved. Reminders are off.'**
  String get jobSavedNoReminders;

  /// No description provided for @turnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get turnOn;

  /// No description provided for @jobUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This job is no longer available'**
  String get jobUnavailable;

  /// No description provided for @remindDeadline.
  ///
  /// In en, this message translates to:
  /// **'Remind me before the deadline'**
  String get remindDeadline;

  /// No description provided for @myCvs.
  ///
  /// In en, this message translates to:
  /// **'My CVs'**
  String get myCvs;

  /// No description provided for @uploadCv.
  ///
  /// In en, this message translates to:
  /// **'Upload CV'**
  String get uploadCv;

  /// No description provided for @uploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get uploading;

  /// No description provided for @cvRules.
  ///
  /// In en, this message translates to:
  /// **'PDF or DOCX, up to 5 MB. Only you can see this list.'**
  String get cvRules;

  /// No description provided for @noCvs.
  ///
  /// In en, this message translates to:
  /// **'Upload a CV to apply for jobs.'**
  String get noCvs;

  /// No description provided for @cvMeta.
  ///
  /// In en, this message translates to:
  /// **'Version {version}, {size} KB'**
  String cvMeta(int version, String size);

  /// No description provided for @cvUploaded.
  ///
  /// In en, this message translates to:
  /// **'CV uploaded.'**
  String get cvUploaded;

  /// No description provided for @cvDeleted.
  ///
  /// In en, this message translates to:
  /// **'CV deleted.'**
  String get cvDeleted;

  /// No description provided for @cvDownloaded.
  ///
  /// In en, this message translates to:
  /// **'CV saved to your device.'**
  String get cvDownloaded;

  /// No description provided for @deleteCvTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this CV?'**
  String get deleteCvTitle;

  /// No description provided for @deleteCvMessage.
  ///
  /// In en, this message translates to:
  /// **'Applications you already sent keep their own copy.'**
  String get deleteCvMessage;

  /// No description provided for @applyForJob.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyForJob;

  /// No description provided for @chooseCv.
  ///
  /// In en, this message translates to:
  /// **'Choose a CV'**
  String get chooseCv;

  /// No description provided for @cvFrozen.
  ///
  /// In en, this message translates to:
  /// **'A copy of this file is sent. Later changes to your CV do not affect it.'**
  String get cvFrozen;

  /// No description provided for @coverLetter.
  ///
  /// In en, this message translates to:
  /// **'Cover letter'**
  String get coverLetter;

  /// No description provided for @coverLetterOptional.
  ///
  /// In en, this message translates to:
  /// **'Cover letter (optional)'**
  String get coverLetterOptional;

  /// No description provided for @submitApplication.
  ///
  /// In en, this message translates to:
  /// **'Submit application'**
  String get submitApplication;

  /// No description provided for @applicationSent.
  ///
  /// In en, this message translates to:
  /// **'Application sent'**
  String get applicationSent;

  /// No description provided for @applicationSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Your application for {job} was submitted.'**
  String applicationSentMessage(String job);

  /// No description provided for @viewApplications.
  ///
  /// In en, this message translates to:
  /// **'View my applications'**
  String get viewApplications;

  /// No description provided for @myApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get myApplications;

  /// No description provided for @noApplications.
  ///
  /// In en, this message translates to:
  /// **'You have not applied for any jobs yet.'**
  String get noApplications;

  /// No description provided for @appliedAt.
  ///
  /// In en, this message translates to:
  /// **'Applied {date}'**
  String appliedAt(String date);

  /// No description provided for @applicationDetails.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get applicationDetails;

  /// No description provided for @submittedCv.
  ///
  /// In en, this message translates to:
  /// **'Submitted CV, version {version}'**
  String submittedCv(int version);

  /// No description provided for @viewJob.
  ///
  /// In en, this message translates to:
  /// **'View job'**
  String get viewJob;

  /// No description provided for @interview.
  ///
  /// In en, this message translates to:
  /// **'Interview'**
  String get interview;

  /// No description provided for @interviewCancelled.
  ///
  /// In en, this message translates to:
  /// **'Interview cancelled'**
  String get interviewCancelled;

  /// No description provided for @joinMeeting.
  ///
  /// In en, this message translates to:
  /// **'Join meeting'**
  String get joinMeeting;

  /// No description provided for @openLink.
  ///
  /// In en, this message translates to:
  /// **'Open this link?'**
  String get openLink;

  /// No description provided for @profileCompletion.
  ///
  /// In en, this message translates to:
  /// **'Profile {percent} complete'**
  String profileCompletion(String percent);

  /// No description provided for @skills.
  ///
  /// In en, this message translates to:
  /// **'Skills'**
  String get skills;

  /// No description provided for @workExperience.
  ///
  /// In en, this message translates to:
  /// **'Work experience'**
  String get workExperience;

  /// No description provided for @workExperienceHint.
  ///
  /// In en, this message translates to:
  /// **'Developer, Acme, 2021-2024'**
  String get workExperienceHint;

  /// No description provided for @certifications.
  ///
  /// In en, this message translates to:
  /// **'Certifications'**
  String get certifications;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change photo'**
  String get changePhoto;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get profileSaved;

  /// No description provided for @reminderSettings.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminderSettings;

  /// No description provided for @enableReminders.
  ///
  /// In en, this message translates to:
  /// **'Reminders on this device'**
  String get enableReminders;

  /// No description provided for @enableRemindersHint.
  ///
  /// In en, this message translates to:
  /// **'Before saved job deadlines and interviews'**
  String get enableRemindersHint;

  /// No description provided for @inexactWarning.
  ///
  /// In en, this message translates to:
  /// **'Reminders may arrive a little late. Allow exact alarms to fix this.'**
  String get inexactWarning;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get openSettings;

  /// No description provided for @scheduledReminders.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get scheduledReminders;

  /// No description provided for @noScheduledReminders.
  ///
  /// In en, this message translates to:
  /// **'No reminders are scheduled.'**
  String get noScheduledReminders;

  /// No description provided for @kindDeadline72h.
  ///
  /// In en, this message translates to:
  /// **'72 hours before a deadline'**
  String get kindDeadline72h;

  /// No description provided for @kindDeadline24h.
  ///
  /// In en, this message translates to:
  /// **'24 hours before a deadline'**
  String get kindDeadline24h;

  /// No description provided for @kindDeadline1h.
  ///
  /// In en, this message translates to:
  /// **'1 hour before a deadline'**
  String get kindDeadline1h;

  /// No description provided for @kindInterview24h.
  ///
  /// In en, this message translates to:
  /// **'24 hours before an interview'**
  String get kindInterview24h;

  /// No description provided for @kindInterview30m.
  ///
  /// In en, this message translates to:
  /// **'30 minutes before an interview'**
  String get kindInterview30m;

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'Job deadlines and interviews'**
  String get reminderChannelDescription;

  /// No description provided for @reminderDeadlineTitle.
  ///
  /// In en, this message translates to:
  /// **'Application deadline'**
  String get reminderDeadlineTitle;

  /// No description provided for @reminderInterviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming interview'**
  String get reminderInterviewTitle;

  /// No description provided for @reminderDeadlineBody.
  ///
  /// In en, this message translates to:
  /// **'{job} closes {when}'**
  String reminderDeadlineBody(String job, String when);

  /// No description provided for @reminderInterviewBody.
  ///
  /// In en, this message translates to:
  /// **'{job}: {when}'**
  String reminderInterviewBody(String job, String when);

  /// No description provided for @publishedJobs.
  ///
  /// In en, this message translates to:
  /// **'Published jobs'**
  String get publishedJobs;

  /// No description provided for @openJobs.
  ///
  /// In en, this message translates to:
  /// **'Open jobs'**
  String get openJobs;

  /// No description provided for @applications.
  ///
  /// In en, this message translates to:
  /// **'Applications'**
  String get applications;

  /// No description provided for @shortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get shortlisted;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @applicationsByStatus.
  ///
  /// In en, this message translates to:
  /// **'Applications by status'**
  String get applicationsByStatus;

  /// No description provided for @manageJobs.
  ///
  /// In en, this message translates to:
  /// **'Manage jobs'**
  String get manageJobs;

  /// No description provided for @createJob.
  ///
  /// In en, this message translates to:
  /// **'Create job'**
  String get createJob;

  /// No description provided for @editJob.
  ///
  /// In en, this message translates to:
  /// **'Edit job'**
  String get editJob;

  /// No description provided for @noAdminJobs.
  ///
  /// In en, this message translates to:
  /// **'No jobs here yet.'**
  String get noAdminJobs;

  /// No description provided for @jobTitle.
  ///
  /// In en, this message translates to:
  /// **'Job title'**
  String get jobTitle;

  /// No description provided for @company.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get company;

  /// No description provided for @salaryFrom.
  ///
  /// In en, this message translates to:
  /// **'Salary from (BDT)'**
  String get salaryFrom;

  /// No description provided for @salaryTo.
  ///
  /// In en, this message translates to:
  /// **'Salary to (BDT)'**
  String get salaryTo;

  /// No description provided for @vacancies.
  ///
  /// In en, this message translates to:
  /// **'Vacancies'**
  String get vacancies;

  /// No description provided for @openingDate.
  ///
  /// In en, this message translates to:
  /// **'Opening date'**
  String get openingDate;

  /// No description provided for @deadline.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get deadline;

  /// No description provided for @publish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get publish;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save as draft'**
  String get saveDraft;

  /// No description provided for @closeJob.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeJob;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @jobUpdated.
  ///
  /// In en, this message translates to:
  /// **'Job saved.'**
  String get jobUpdated;

  /// No description provided for @changeJobStatusMessage.
  ///
  /// In en, this message translates to:
  /// **'Change {job} to {status}?'**
  String changeJobStatusMessage(String job, String status);

  /// No description provided for @noApplicants.
  ///
  /// In en, this message translates to:
  /// **'No applicants here yet.'**
  String get noApplicants;

  /// No description provided for @applicantDetails.
  ///
  /// In en, this message translates to:
  /// **'Applicant'**
  String get applicantDetails;

  /// No description provided for @updateStatus.
  ///
  /// In en, this message translates to:
  /// **'Update status'**
  String get updateStatus;

  /// No description provided for @updateStatusMessage.
  ///
  /// In en, this message translates to:
  /// **'Change {name} to {status}? The applicant will see this.'**
  String updateStatusMessage(String name, String status);

  /// No description provided for @applicationUpdated.
  ///
  /// In en, this message translates to:
  /// **'Application updated.'**
  String get applicationUpdated;

  /// No description provided for @scheduleInterview.
  ///
  /// In en, this message translates to:
  /// **'Schedule interview'**
  String get scheduleInterview;

  /// No description provided for @reschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get reschedule;

  /// No description provided for @cancelInterview.
  ///
  /// In en, this message translates to:
  /// **'Cancel interview'**
  String get cancelInterview;

  /// No description provided for @cancelInterviewMessage.
  ///
  /// In en, this message translates to:
  /// **'The application goes back to Shortlisted.'**
  String get cancelInterviewMessage;

  /// No description provided for @interviewTime.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get interviewTime;

  /// No description provided for @interviewLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get interviewLocation;

  /// No description provided for @meetingLink.
  ///
  /// In en, this message translates to:
  /// **'Meeting link'**
  String get meetingLink;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get instructions;

  /// No description provided for @saveInterview.
  ///
  /// In en, this message translates to:
  /// **'Save interview'**
  String get saveInterview;

  /// No description provided for @interviewSaved.
  ///
  /// In en, this message translates to:
  /// **'Interview scheduled.'**
  String get interviewSaved;

  /// No description provided for @typeFullTime.
  ///
  /// In en, this message translates to:
  /// **'Full time'**
  String get typeFullTime;

  /// No description provided for @typePartTime.
  ///
  /// In en, this message translates to:
  /// **'Part time'**
  String get typePartTime;

  /// No description provided for @typeContract.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get typeContract;

  /// No description provided for @typeInternship.
  ///
  /// In en, this message translates to:
  /// **'Internship'**
  String get typeInternship;

  /// No description provided for @typeRemote.
  ///
  /// In en, this message translates to:
  /// **'Remote'**
  String get typeRemote;

  /// No description provided for @catEngineering.
  ///
  /// In en, this message translates to:
  /// **'Engineering'**
  String get catEngineering;

  /// No description provided for @catDesign.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get catDesign;

  /// No description provided for @catMarketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get catMarketing;

  /// No description provided for @catFinance.
  ///
  /// In en, this message translates to:
  /// **'Finance'**
  String get catFinance;

  /// No description provided for @catSales.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get catSales;

  /// No description provided for @catHumanResources.
  ///
  /// In en, this message translates to:
  /// **'Human resources'**
  String get catHumanResources;

  /// No description provided for @catEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get catEducation;

  /// No description provided for @catHealthcare.
  ///
  /// In en, this message translates to:
  /// **'Healthcare'**
  String get catHealthcare;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @statusDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get statusDraft;

  /// No description provided for @statusPublished.
  ///
  /// In en, this message translates to:
  /// **'Published'**
  String get statusPublished;

  /// No description provided for @statusClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get statusClosed;

  /// No description provided for @statusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statusArchived;

  /// No description provided for @appSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get appSubmitted;

  /// No description provided for @appUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get appUnderReview;

  /// No description provided for @appShortlisted.
  ///
  /// In en, this message translates to:
  /// **'Shortlisted'**
  String get appShortlisted;

  /// No description provided for @appInterviewScheduled.
  ///
  /// In en, this message translates to:
  /// **'Interview scheduled'**
  String get appInterviewScheduled;

  /// No description provided for @appSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get appSelected;

  /// No description provided for @appRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get appRejected;

  /// No description provided for @errRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get errRequired;

  /// No description provided for @errEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get errEmailInvalid;

  /// No description provided for @errPasswordMin.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get errPasswordMin;

  /// No description provided for @errPasswordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'The passwords do not match.'**
  String get errPasswordNotMatch;

  /// No description provided for @errPhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number.'**
  String get errPhoneInvalid;

  /// No description provided for @errNumberMin.
  ///
  /// In en, this message translates to:
  /// **'Enter {min} or more.'**
  String errNumberMin(int min);

  /// No description provided for @errLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Use a link that starts with https://'**
  String get errLinkInvalid;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get errNetwork;

  /// No description provided for @errPermission.
  ///
  /// In en, this message translates to:
  /// **'You do not have access to this.'**
  String get errPermission;

  /// No description provided for @errNotFound.
  ///
  /// In en, this message translates to:
  /// **'This is no longer available.'**
  String get errNotFound;

  /// No description provided for @errUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errUnknown;

  /// No description provided for @errInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'The email or password is incorrect.'**
  String get errInvalidCredentials;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get errEmailInUse;

  /// No description provided for @errQuotaReached.
  ///
  /// In en, this message translates to:
  /// **'The service has reached its daily limit. Try again tomorrow.'**
  String get errQuotaReached;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment and try again.'**
  String get errTooManyRequests;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get errUserDisabled;

  /// No description provided for @errSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Log in again.'**
  String get errSessionExpired;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Fill in every required field correctly.'**
  String get errInvalidInput;

  /// No description provided for @errJobClosed.
  ///
  /// In en, this message translates to:
  /// **'This job no longer accepts applications.'**
  String get errJobClosed;

  /// No description provided for @errAlreadyApplied.
  ///
  /// In en, this message translates to:
  /// **'You have already applied for this job.'**
  String get errAlreadyApplied;

  /// No description provided for @errEmailNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Verify your email before applying.'**
  String get errEmailNotVerified;

  /// No description provided for @errCvRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a CV first.'**
  String get errCvRequired;

  /// No description provided for @errCvType.
  ///
  /// In en, this message translates to:
  /// **'Choose a PDF or DOCX file.'**
  String get errCvType;

  /// No description provided for @errCvTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The file is larger than 5 MB.'**
  String get errCvTooLarge;

  /// No description provided for @errCvEmpty.
  ///
  /// In en, this message translates to:
  /// **'The file is empty.'**
  String get errCvEmpty;

  /// No description provided for @errImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'This photo is too large. Choose another one.'**
  String get errImageTooLarge;

  /// No description provided for @errInterviewInPast.
  ///
  /// In en, this message translates to:
  /// **'Choose an interview time in the future.'**
  String get errInterviewInPast;

  /// No description provided for @errInterviewPlace.
  ///
  /// In en, this message translates to:
  /// **'Add a location or a meeting link.'**
  String get errInterviewPlace;

  /// No description provided for @errDeadlineInPast.
  ///
  /// In en, this message translates to:
  /// **'Choose a deadline in the future before publishing.'**
  String get errDeadlineInPast;

  /// No description provided for @errDeadlineBeforeOpening.
  ///
  /// In en, this message translates to:
  /// **'The deadline must be after the opening date.'**
  String get errDeadlineBeforeOpening;

  /// No description provided for @errNotificationsDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked for this app.'**
  String get errNotificationsDenied;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello, {name}'**
  String hello(String name);

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Take the next step'**
  String get homeHeadline;

  /// No description provided for @dashboardHeadline.
  ///
  /// In en, this message translates to:
  /// **'Your hiring at a glance'**
  String get dashboardHeadline;

  /// No description provided for @daysLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day left} other{{count} days left}}'**
  String daysLeft(int count);

  /// No description provided for @hoursLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour left} other{{count} hours left}}'**
  String hoursLeft(int count);

  /// No description provided for @closingSoon.
  ///
  /// In en, this message translates to:
  /// **'Closes within the hour'**
  String get closingSoon;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Your progress'**
  String get progress;

  /// No description provided for @decision.
  ///
  /// In en, this message translates to:
  /// **'Decision'**
  String get decision;

  /// No description provided for @pipeline.
  ///
  /// In en, this message translates to:
  /// **'Hiring pipeline'**
  String get pipeline;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['bn', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
