import 'package:equatable/equatable.dart';

enum UserRole { jobSeeker, admin }

/// The signed-in session.
class AppUser extends Equatable {
  const AppUser({required this.uid, required this.email, required this.emailVerified, required this.role});

  final String uid;
  final String email;
  final bool emailVerified;
  final UserRole role;

  bool get isAdmin => role == UserRole.admin;

  @override
  List<Object?> get props => [uid, email, emailVerified, role];
}
