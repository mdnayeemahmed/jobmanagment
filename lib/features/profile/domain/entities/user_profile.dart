import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  const UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    this.phone = '',
    this.photoUrl = '',
    this.qualifications = const [],
    this.skills = const [],
    this.experience = const [],
    this.certifications = const [],
  });

  final String uid;
  final String name;
  final String email;
  final String phone;
  final String photoUrl;
  final List<String> qualifications;
  final List<String> skills;
  final List<String> experience;
  final List<String> certifications;

  /// Share of the profile that is filled in, from 0 to 1.
  double get completion {
    final done = [
      name.isNotEmpty,
      phone.isNotEmpty,
      photoUrl.isNotEmpty,
      qualifications.isNotEmpty,
      skills.isNotEmpty,
      experience.isNotEmpty,
      certifications.isNotEmpty,
    ];
    return done.where((d) => d).length / done.length;
  }

  UserProfile copyWith({
    String? name,
    String? phone,
    String? photoUrl,
    List<String>? qualifications,
    List<String>? skills,
    List<String>? experience,
    List<String>? certifications,
  }) => UserProfile(
    uid: uid,
    email: email,
    name: name ?? this.name,
    phone: phone ?? this.phone,
    photoUrl: photoUrl ?? this.photoUrl,
    qualifications: qualifications ?? this.qualifications,
    skills: skills ?? this.skills,
    experience: experience ?? this.experience,
    certifications: certifications ?? this.certifications,
  );

  @override
  List<Object?> get props => [
    uid,
    name,
    email,
    phone,
    photoUrl,
    qualifications,
    skills,
    experience,
    certifications,
  ];
}
