import 'package:jobmanagment/features/authentication/domain/entities/app_user.dart';

class AppUserModel {
  const AppUserModel({
    required this.uid,
    required this.email,
    required this.emailVerified,
    required this.isAdmin,
  });

  final String uid;
  final String email;
  final bool emailVerified;
  final bool isAdmin;

  AppUser toEntity() => AppUser(
    uid: uid,
    email: email,
    emailVerified: emailVerified,
    role: isAdmin ? UserRole.admin : UserRole.jobSeeker,
  );
}
