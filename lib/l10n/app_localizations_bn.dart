// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'জব ম্যানেজমেন্ট';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get cancel => 'বাতিল';

  @override
  String get delete => 'মুছুন';

  @override
  String get edit => 'সম্পাদনা';

  @override
  String get add => 'যোগ করুন';

  @override
  String get all => 'সব';

  @override
  String get any => 'যেকোনো';

  @override
  String get clear => 'মুছে ফেলুন';

  @override
  String get open => 'খুলুন';

  @override
  String get allow => 'অনুমতি দিন';

  @override
  String get save => 'চাকরি সংরক্ষণ করুন';

  @override
  String get unsave => 'সংরক্ষণ থেকে সরান';

  @override
  String get saveChanges => 'পরিবর্তন সংরক্ষণ করুন';

  @override
  String get notSet => 'নির্ধারিত নয়';

  @override
  String get download => 'ডাউনলোড';

  @override
  String get replace => 'প্রতিস্থাপন';

  @override
  String get status => 'অবস্থা';

  @override
  String get language => 'ভাষা';

  @override
  String get logout => 'লগ আউট';

  @override
  String get logoutMessage => 'এই ডিভাইসের রিমাইন্ডারগুলো বাতিল হয়ে যাবে।';

  @override
  String get administrator => 'অ্যাডমিনিস্ট্রেটর';

  @override
  String get navJobs => 'চাকরি';

  @override
  String get navSaved => 'সংরক্ষিত';

  @override
  String get navApplications => 'আবেদন';

  @override
  String get navProfile => 'প্রোফাইল';

  @override
  String get navDashboard => 'ড্যাশবোর্ড';

  @override
  String get navApplicants => 'আবেদনকারী';

  @override
  String get navAccount => 'অ্যাকাউন্ট';

  @override
  String get loginTitle => 'আবার স্বাগতম';

  @override
  String get loginSubtitle =>
      'চাকরি খুঁজতে বা আপনার বিজ্ঞপ্তি পরিচালনা করতে লগ ইন করুন।';

  @override
  String get login => 'লগ ইন';

  @override
  String get email => 'ইমেইল';

  @override
  String get password => 'পাসওয়ার্ড';

  @override
  String get confirmPassword => 'পাসওয়ার্ড নিশ্চিত করুন';

  @override
  String get forgotPassword => 'পাসওয়ার্ড ভুলে গেছেন?';

  @override
  String get noAccount => 'নতুন? অ্যাকাউন্ট তৈরি করুন';

  @override
  String get haveAccount => 'অ্যাকাউন্ট আছে? লগ ইন করুন';

  @override
  String get registerTitle => 'আপনার অ্যাকাউন্ট তৈরি করুন';

  @override
  String get registerSubtitle =>
      'চাকরিতে আবেদন করুন এবং প্রতিটি আবেদনের খোঁজ রাখুন।';

  @override
  String get register => 'অ্যাকাউন্ট তৈরি করুন';

  @override
  String get fullName => 'পুরো নাম';

  @override
  String get resetTitle => 'পাসওয়ার্ড রিসেট করুন';

  @override
  String get resetSubtitle =>
      'নতুন পাসওয়ার্ড বেছে নেওয়ার জন্য আমরা আপনাকে একটি লিংক ইমেইল করব।';

  @override
  String get sendResetLink => 'রিসেট লিংক পাঠান';

  @override
  String get resetSent =>
      'এই ঠিকানায় অ্যাকাউন্ট থাকলে রিসেট লিংক পাঠানো হয়েছে।';

  @override
  String get verifyTitle => 'আপনার ইমেইল যাচাই করুন';

  @override
  String verifySubtitle(String email) {
    return 'আমরা $email ঠিকানায় একটি লিংক পাঠিয়েছি। সেটি খুলে এখানে ফিরে আসুন।';
  }

  @override
  String get verifiedContinue => 'আমি ইমেইল যাচাই করেছি';

  @override
  String get resendEmail => 'আবার ইমেইল পাঠান';

  @override
  String get verificationSent => 'যাচাইকরণ ইমেইল পাঠানো হয়েছে।';

  @override
  String get stillUnverified => 'আপনার ইমেইল এখনো যাচাই করা হয়নি।';

  @override
  String get findJobs => 'চাকরি খুঁজুন';

  @override
  String get searchHint => 'পদ, প্রতিষ্ঠান বা কীওয়ার্ড';

  @override
  String get filters => 'ফিল্টার';

  @override
  String get applyFilters => 'চাকরি দেখুন';

  @override
  String get city => 'শহর';

  @override
  String get cityHint => 'যেমন ঢাকা';

  @override
  String get category => 'ক্যাটাগরি';

  @override
  String get jobType => 'চাকরির ধরন';

  @override
  String get minSalary => 'সর্বনিম্ন বেতন (মাসিক টাকা)';

  @override
  String get noJobs => 'আপনার অনুসন্ধানের সাথে মেলে এমন কোনো চাকরি নেই।';

  @override
  String get expired => 'মেয়াদোত্তীর্ণ';

  @override
  String salaryRange(String min, String max) {
    return 'মাসিক $min - $max টাকা';
  }

  @override
  String deadlineAt(String date) {
    return 'শেষ সময়: $date';
  }

  @override
  String opensAt(String date) {
    return 'শুরু: $date';
  }

  @override
  String vacancyCount(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countStringটি শূন্যপদ',
    );
    return '$_temp0';
  }

  @override
  String get jobDetails => 'চাকরির বিবরণ';

  @override
  String get description => 'বিবরণ';

  @override
  String get requirements => 'প্রয়োজনীয়তা';

  @override
  String get qualifications => 'শিক্ষাগত যোগ্যতা';

  @override
  String get qualificationsHint => 'বিএসসি ইন সিএসই, ২০২২';

  @override
  String get experience => 'অভিজ্ঞতা';

  @override
  String get applyNow => 'এখনই আবেদন করুন';

  @override
  String get alreadyApplied => 'আপনি আবেদন করেছেন';

  @override
  String get applicationsClosed => 'আবেদন বন্ধ';

  @override
  String get notOpenYet => 'এখনো শুরু হয়নি';

  @override
  String get savedJobs => 'সংরক্ষিত চাকরি';

  @override
  String get noSavedJobs => 'সংরক্ষণ করা চাকরি এখানে দেখা যাবে।';

  @override
  String get jobSaved =>
      'চাকরি সংরক্ষিত। শেষ সময়ের আগে মনে করিয়ে দেওয়া হবে।';

  @override
  String get jobSavedNoReminders => 'চাকরি সংরক্ষিত। রিমাইন্ডার বন্ধ আছে।';

  @override
  String get turnOn => 'চালু করুন';

  @override
  String get jobUnavailable => 'এই চাকরিটি আর নেই';

  @override
  String get remindDeadline => 'শেষ সময়ের আগে মনে করিয়ে দিন';

  @override
  String get myCvs => 'আমার সিভি';

  @override
  String get uploadCv => 'সিভি আপলোড করুন';

  @override
  String get uploading => 'আপলোড হচ্ছে...';

  @override
  String get cvRules =>
      'পিডিএফ বা ডকএক্স, সর্বোচ্চ ৫ এমবি। এই তালিকা শুধু আপনি দেখতে পারেন।';

  @override
  String get noCvs => 'আবেদন করতে একটি সিভি আপলোড করুন।';

  @override
  String cvMeta(int version, String size) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'সংস্করণ $versionString, $size কেবি';
  }

  @override
  String get cvUploaded => 'সিভি আপলোড হয়েছে।';

  @override
  String get cvDeleted => 'সিভি মুছে ফেলা হয়েছে।';

  @override
  String get cvDownloaded => 'সিভি আপনার ডিভাইসে সংরক্ষিত হয়েছে।';

  @override
  String get deleteCvTitle => 'এই সিভি মুছবেন?';

  @override
  String get deleteCvMessage => 'ইতিমধ্যে পাঠানো আবেদনগুলোতে নিজস্ব কপি থাকবে।';

  @override
  String get applyForJob => 'আবেদন';

  @override
  String get chooseCv => 'একটি সিভি বেছে নিন';

  @override
  String get cvFrozen =>
      'এই ফাইলের একটি কপি পাঠানো হবে। পরে সিভি বদলালে এতে প্রভাব পড়বে না।';

  @override
  String get coverLetter => 'কভার লেটার';

  @override
  String get coverLetterOptional => 'কভার লেটার (ঐচ্ছিক)';

  @override
  String get submitApplication => 'আবেদন জমা দিন';

  @override
  String get applicationSent => 'আবেদন পাঠানো হয়েছে';

  @override
  String applicationSentMessage(String job) {
    return '$job পদে আপনার আবেদন জমা হয়েছে।';
  }

  @override
  String get viewApplications => 'আমার আবেদন দেখুন';

  @override
  String get myApplications => 'আমার আবেদন';

  @override
  String get noApplications => 'আপনি এখনো কোনো চাকরিতে আবেদন করেননি।';

  @override
  String appliedAt(String date) {
    return 'আবেদন: $date';
  }

  @override
  String get applicationDetails => 'আবেদন';

  @override
  String submittedCv(int version) {
    final intl.NumberFormat versionNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String versionString = versionNumberFormat.format(version);

    return 'জমা দেওয়া সিভি, সংস্করণ $versionString';
  }

  @override
  String get viewJob => 'চাকরি দেখুন';

  @override
  String get interview => 'সাক্ষাৎকার';

  @override
  String get interviewCancelled => 'সাক্ষাৎকার বাতিল';

  @override
  String get joinMeeting => 'মিটিংয়ে যোগ দিন';

  @override
  String get openLink => 'এই লিংক খুলবেন?';

  @override
  String profileCompletion(String percent) {
    return 'প্রোফাইল $percent সম্পূর্ণ';
  }

  @override
  String get skills => 'দক্ষতা';

  @override
  String get workExperience => 'কাজের অভিজ্ঞতা';

  @override
  String get workExperienceHint => 'ডেভেলপার, একমি, ২০২১-২০২৪';

  @override
  String get certifications => 'সনদ';

  @override
  String get phone => 'ফোন';

  @override
  String get editProfile => 'প্রোফাইল সম্পাদনা';

  @override
  String get changePhoto => 'ছবি পরিবর্তন করুন';

  @override
  String get profileSaved => 'প্রোফাইল সংরক্ষিত হয়েছে।';

  @override
  String get reminderSettings => 'রিমাইন্ডার';

  @override
  String get enableReminders => 'এই ডিভাইসে রিমাইন্ডার';

  @override
  String get enableRemindersHint =>
      'সংরক্ষিত চাকরির শেষ সময় ও সাক্ষাৎকারের আগে';

  @override
  String get inexactWarning =>
      'রিমাইন্ডার কিছুটা দেরিতে আসতে পারে। ঠিক করতে এক্স্যাক্ট অ্যালার্মের অনুমতি দিন।';

  @override
  String get openSettings => 'সেটিংস';

  @override
  String get scheduledReminders => 'নির্ধারিত';

  @override
  String get noScheduledReminders => 'কোনো রিমাইন্ডার নির্ধারিত নেই।';

  @override
  String get kindDeadline72h => 'শেষ সময়ের ৭২ ঘণ্টা আগে';

  @override
  String get kindDeadline24h => 'শেষ সময়ের ২৪ ঘণ্টা আগে';

  @override
  String get kindDeadline1h => 'শেষ সময়ের ১ ঘণ্টা আগে';

  @override
  String get kindInterview24h => 'সাক্ষাৎকারের ২৪ ঘণ্টা আগে';

  @override
  String get kindInterview30m => 'সাক্ষাৎকারের ৩০ মিনিট আগে';

  @override
  String get reminderChannelName => 'রিমাইন্ডার';

  @override
  String get reminderChannelDescription => 'চাকরির শেষ সময় ও সাক্ষাৎকার';

  @override
  String get reminderDeadlineTitle => 'আবেদনের শেষ সময়';

  @override
  String get reminderInterviewTitle => 'আসন্ন সাক্ষাৎকার';

  @override
  String reminderDeadlineBody(String job, String when) {
    return '$job: শেষ সময় $when';
  }

  @override
  String reminderInterviewBody(String job, String when) {
    return '$job: $when';
  }

  @override
  String get publishedJobs => 'প্রকাশিত চাকরি';

  @override
  String get openJobs => 'চলমান চাকরি';

  @override
  String get applications => 'আবেদন';

  @override
  String get shortlisted => 'বাছাইকৃত';

  @override
  String get reports => 'রিপোর্ট';

  @override
  String get applicationsByStatus => 'অবস্থা অনুযায়ী আবেদন';

  @override
  String get manageJobs => 'চাকরি পরিচালনা';

  @override
  String get createJob => 'চাকরি তৈরি করুন';

  @override
  String get editJob => 'চাকরি সম্পাদনা';

  @override
  String get noAdminJobs => 'এখানে এখনো কোনো চাকরি নেই।';

  @override
  String get jobTitle => 'পদের নাম';

  @override
  String get company => 'প্রতিষ্ঠান';

  @override
  String get salaryFrom => 'বেতন শুরু (টাকা)';

  @override
  String get salaryTo => 'বেতন সর্বোচ্চ (টাকা)';

  @override
  String get vacancies => 'শূন্যপদ';

  @override
  String get openingDate => 'শুরুর তারিখ';

  @override
  String get deadline => 'শেষ সময়';

  @override
  String get publish => 'প্রকাশ করুন';

  @override
  String get saveDraft => 'খসড়া সংরক্ষণ করুন';

  @override
  String get closeJob => 'বন্ধ করুন';

  @override
  String get archive => 'আর্কাইভ';

  @override
  String get jobUpdated => 'চাকরি সংরক্ষিত হয়েছে।';

  @override
  String changeJobStatusMessage(String job, String status) {
    return '$job এর অবস্থা $status করবেন?';
  }

  @override
  String get noApplicants => 'এখানে এখনো কোনো আবেদনকারী নেই।';

  @override
  String get applicantDetails => 'আবেদনকারী';

  @override
  String get updateStatus => 'অবস্থা পরিবর্তন করুন';

  @override
  String updateStatusMessage(String name, String status) {
    return '$name এর অবস্থা $status করবেন? আবেদনকারী এটি দেখতে পাবেন।';
  }

  @override
  String get applicationUpdated => 'আবেদন হালনাগাদ হয়েছে।';

  @override
  String get scheduleInterview => 'সাক্ষাৎকার নির্ধারণ করুন';

  @override
  String get reschedule => 'সময় পরিবর্তন';

  @override
  String get cancelInterview => 'সাক্ষাৎকার বাতিল করুন';

  @override
  String get cancelInterviewMessage =>
      'আবেদনটি আবার বাছাইকৃত অবস্থায় ফিরে যাবে।';

  @override
  String get interviewTime => 'তারিখ ও সময়';

  @override
  String get interviewLocation => 'স্থান';

  @override
  String get meetingLink => 'মিটিং লিংক';

  @override
  String get instructions => 'নির্দেশনা';

  @override
  String get saveInterview => 'সাক্ষাৎকার সংরক্ষণ করুন';

  @override
  String get interviewSaved => 'সাক্ষাৎকার নির্ধারিত হয়েছে।';

  @override
  String get typeFullTime => 'পূর্ণকালীন';

  @override
  String get typePartTime => 'খণ্ডকালীন';

  @override
  String get typeContract => 'চুক্তিভিত্তিক';

  @override
  String get typeInternship => 'ইন্টার্নশিপ';

  @override
  String get typeRemote => 'রিমোট';

  @override
  String get catEngineering => 'প্রকৌশল';

  @override
  String get catDesign => 'ডিজাইন';

  @override
  String get catMarketing => 'মার্কেটিং';

  @override
  String get catFinance => 'অর্থ ও হিসাব';

  @override
  String get catSales => 'বিক্রয়';

  @override
  String get catHumanResources => 'মানবসম্পদ';

  @override
  String get catEducation => 'শিক্ষা';

  @override
  String get catHealthcare => 'স্বাস্থ্যসেবা';

  @override
  String get catOther => 'অন্যান্য';

  @override
  String get statusDraft => 'খসড়া';

  @override
  String get statusPublished => 'প্রকাশিত';

  @override
  String get statusClosed => 'বন্ধ';

  @override
  String get statusArchived => 'আর্কাইভকৃত';

  @override
  String get appSubmitted => 'জমা হয়েছে';

  @override
  String get appUnderReview => 'পর্যালোচনাধীন';

  @override
  String get appShortlisted => 'বাছাইকৃত';

  @override
  String get appInterviewScheduled => 'সাক্ষাৎকার নির্ধারিত';

  @override
  String get appSelected => 'নির্বাচিত';

  @override
  String get appRejected => 'প্রত্যাখ্যাত';

  @override
  String get errRequired => 'এই ঘরটি পূরণ করুন।';

  @override
  String get errEmailInvalid => 'সঠিক ইমেইল ঠিকানা দিন।';

  @override
  String get errPasswordMin => 'কমপক্ষে ৮টি অক্ষর ব্যবহার করুন।';

  @override
  String get errPasswordNotMatch => 'পাসওয়ার্ড দুটি মিলছে না।';

  @override
  String get errPhoneInvalid => 'সঠিক ফোন নম্বর দিন।';

  @override
  String errNumberMin(int min) {
    final intl.NumberFormat minNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String minString = minNumberFormat.format(min);

    return '$minString বা তার বেশি লিখুন।';
  }

  @override
  String get errLinkInvalid => 'https:// দিয়ে শুরু হওয়া লিংক দিন।';

  @override
  String get errNetwork => 'সংযোগ নেই। ইন্টারনেট দেখে আবার চেষ্টা করুন।';

  @override
  String get errPermission => 'এটিতে আপনার প্রবেশাধিকার নেই।';

  @override
  String get errNotFound => 'এটি আর নেই।';

  @override
  String get errUnknown => 'কিছু একটা সমস্যা হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get errInvalidCredentials => 'ইমেইল বা পাসওয়ার্ড ভুল।';

  @override
  String get errEmailInUse => 'এই ইমেইলে ইতিমধ্যে অ্যাকাউন্ট আছে।';

  @override
  String get errQuotaReached =>
      'সেবাটির আজকের সীমা শেষ হয়ে গেছে। আগামীকাল আবার চেষ্টা করুন।';

  @override
  String get errTooManyRequests =>
      'অনেকবার চেষ্টা হয়েছে। একটু পরে আবার চেষ্টা করুন।';

  @override
  String get errUserDisabled => 'এই অ্যাকাউন্টটি নিষ্ক্রিয় করা হয়েছে।';

  @override
  String get errSessionExpired => 'সেশনের মেয়াদ শেষ। আবার লগ ইন করুন।';

  @override
  String get errInvalidInput => 'সব প্রয়োজনীয় ঘর সঠিকভাবে পূরণ করুন।';

  @override
  String get errJobClosed => 'এই চাকরিতে আর আবেদন নেওয়া হচ্ছে না।';

  @override
  String get errAlreadyApplied => 'আপনি এই চাকরিতে ইতিমধ্যে আবেদন করেছেন।';

  @override
  String get errEmailNotVerified => 'আবেদনের আগে ইমেইল যাচাই করুন।';

  @override
  String get errCvRequired => 'আগে একটি সিভি বেছে নিন।';

  @override
  String get errCvType => 'পিডিএফ বা ডকএক্স ফাইল বেছে নিন।';

  @override
  String get errCvTooLarge => 'ফাইলটি ৫ এমবির চেয়ে বড়।';

  @override
  String get errCvEmpty => 'ফাইলটি খালি।';

  @override
  String get errImageTooLarge => 'ছবিটি খুব বড়। অন্য একটি ছবি বেছে নিন।';

  @override
  String get errInterviewInPast => 'ভবিষ্যতের একটি সময় বেছে নিন।';

  @override
  String get errInterviewPlace => 'স্থান বা মিটিং লিংক দিন।';

  @override
  String get errDeadlineInPast => 'প্রকাশের আগে ভবিষ্যতের শেষ সময় দিন।';

  @override
  String get errDeadlineBeforeOpening =>
      'শেষ সময় অবশ্যই শুরুর তারিখের পরে হতে হবে।';

  @override
  String get errNotificationsDenied => 'এই অ্যাপের নোটিফিকেশন বন্ধ করা আছে।';

  @override
  String get showPassword => 'পাসওয়ার্ড দেখুন';

  @override
  String get hidePassword => 'পাসওয়ার্ড লুকান';

  @override
  String hello(String name) {
    return 'হ্যালো, $name';
  }

  @override
  String get homeHeadline => 'এগিয়ে যান পরের ধাপে';

  @override
  String get dashboardHeadline => 'এক নজরে আপনার নিয়োগ';

  @override
  String daysLeft(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'আর $countString দিন বাকি',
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
      other: 'আর $countString ঘণ্টা বাকি',
    );
    return '$_temp0';
  }

  @override
  String get closingSoon => 'এক ঘণ্টার মধ্যে শেষ হবে';

  @override
  String get progress => 'আপনার অগ্রগতি';

  @override
  String get decision => 'সিদ্ধান্ত';

  @override
  String get pipeline => 'নিয়োগের ধাপসমূহ';

  @override
  String get seeAll => 'সব দেখুন';
}
