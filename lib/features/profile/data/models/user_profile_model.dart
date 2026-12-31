import 'package:jobmanagment/features/profile/domain/entities/user_profile.dart';

class UserProfileModel {
  const UserProfileModel(this._profile);
  final UserProfile _profile;

  factory UserProfileModel.fromMap(String uid, Map<String, dynamic> map) => UserProfileModel(
    UserProfile(
      uid: uid,
      name: map['name'] as String? ?? '',
      email: map['email'] as String? ?? '',
      phone: map['phone'] as String? ?? '',
      photoUrl: map['profileImage'] as String? ?? '',
      qualifications: stringList(map['qualifications']),
      skills: stringList(map['skills']),
      experience: stringList(map['experience']),
      certifications: stringList(map['certifications']),
    ),
  );

  /// Only the fields a user may edit: role, email and createdAt are protected.
  Map<String, dynamic> toMap() => {
    'name': _profile.name,
    'phone': _profile.phone,
    'profileImage': _profile.photoUrl,
    'qualifications': _profile.qualifications,
    'skills': _profile.skills,
    'experience': _profile.experience,
    'certifications': _profile.certifications,
  };

  UserProfile toEntity() => _profile;
}

List<String> stringList(Object? value) => value is List ? value.map((e) => '$e').toList() : const [];
