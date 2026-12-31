import 'package:flutter_test/flutter_test.dart';
import 'package:jobmanagment/core/routes/app_routes.dart';
import 'package:jobmanagment/core/utils/view_status.dart';
import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';
import 'package:jobmanagment/features/authentication/presentation/bloc/auth_bloc.dart';

import '../helpers.dart';

void main() {
  String? go(AppUser? user, String location) =>
      AppRoutes.redirect(AuthState(status: ViewStatus.success, user: user), location);

  test('waits on the splash page until the session is known', () {
    expect(AppRoutes.redirect(const AuthState(), '/home'), '/');
    expect(AppRoutes.redirect(const AuthState(), '/'), isNull);
  });

  test('signed-out users only reach the public pages', () {
    expect(go(null, '/home'), '/login');
    expect(go(null, '/admin'), '/login');
    expect(go(null, '/register'), isNull);
    expect(go(null, '/forgot-password'), isNull);
  });

  test('job seekers cannot enter the admin area', () {
    expect(go(seeker, '/login'), '/home');
    for (final path in ['/admin', '/admin/jobs', '/admin/applicant/x', '/admin/job-form']) {
      expect(go(seeker, path), '/home', reason: path);
    }
    expect(go(seeker, '/jobs/1/apply'), isNull);
  });

  test('unverified job seekers must verify first', () {
    expect(go(unverified, '/home'), '/verify-email');
    expect(go(unverified, '/verify-email'), isNull);
    expect(go(seeker, '/verify-email'), '/home');
  });

  test('admins stay in the admin area but may preview a job', () {
    expect(go(admin, '/'), '/admin');
    expect(go(admin, '/home'), '/admin');
    expect(go(admin, '/jobs/1'), isNull);
    expect(go(admin, '/jobs/1/apply'), '/admin');
    expect(go(admin, '/admin/applicants'), isNull);
  });
}
