import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';

abstract class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const register = '/register';
  static const forgotPassword = '/forgot-password';
  static const verifyEmail = '/verify-email';

  // Job seeker
  static const home = '/home';
  static const saved = '/saved';
  static const applications = '/applications';
  static const profile = '/profile';
  static const editProfile = '/profile/edit';
  static const cvs = '/cvs';
  static const reminders = '/reminders';

  // Administrator
  static const admin = '/admin';
  static const adminJobs = '/admin/jobs';
  static const adminApplicants = '/admin/applicants';
  static const adminAccount = '/admin/account';
  static const jobForm = '/admin/job-form';
  static const reports = '/admin/reports';

  static String job(String id) => '/jobs/$id';
  static String apply(String id) => '/jobs/$id/apply';
  static String application(String id) => '/applications/$id';
  static String jobApplicants(String jobId) => '/admin/job-applicants/$jobId';
  static String applicant(String id) => '/admin/applicant/$id';
  static String interviewForm(String id) => '/admin/applicant/$id/interview';

  static const _public = {login, register, forgotPassword};

  /// Decides who may be where. Returns the page to go to, or null to stay.
  static String? redirect(AuthState auth, String location) {
    if (!auth.isKnown) return location == splash ? null : splash;

    final user = auth.user;
    if (user == null) return _public.contains(location) ? null : login;
    if (!user.isAdmin && !user.emailVerified) return location == verifyEmail ? null : verifyEmail;

    final start = user.isAdmin ? admin : home;
    if (location == splash || location == verifyEmail || _public.contains(location)) return start;

    final inAdminArea = location == admin || location.startsWith('$admin/');
    if (inAdminArea) return user.isAdmin ? null : start;
    // Admins may preview a job page; everything else outside is for job seekers.
    final isJobPage = location.startsWith('/jobs/') && !location.endsWith('/apply');
    return user.isAdmin && !isJobPage ? start : null;
  }
}
