import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jobmanagment/core/errors/failures.dart';
import 'package:jobmanagment/features/profile/data/models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  /// Creates the user document if it is missing, always as a job seeker.
  Future<void> ensureProfile({required String uid, required String email, required String name});
  Future<UserProfileModel?> getProfile(String uid);
  Future<void> updateProfile(String uid, UserProfileModel profile);

  /// Returns the chosen photo as a small data URI, or null if the picker was closed.
  Future<String?> pickPhoto();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._firestore, this._picker);
  final FirebaseFirestore _firestore;
  final ImagePicker _picker;

  // The photo is stored inside the user document, so it has to stay small.
  static const _maxPhotoBytes = 250 * 1024;

  DocumentReference<Map<String, dynamic>> _doc(String uid) => _firestore.collection('users').doc(uid);

  @override
  Future<void> ensureProfile({required String uid, required String email, required String name}) =>
      // Sign-up and the first profile load can both get here; a transaction keeps
      // the second one from overwriting protected fields.
      _firestore.runTransaction((tx) async {
        final snapshot = await tx.get(_doc(uid));
        if (snapshot.exists) {
          if (name.isNotEmpty) tx.update(_doc(uid), {'name': name});
          return;
        }
        tx.set(_doc(uid), {
          'name': name.isEmpty ? email.split('@').first : name,
          'email': email,
          'role': 'job_seeker',
          'createdAt': FieldValue.serverTimestamp(),
        });
      });

  @override
  Future<UserProfileModel?> getProfile(String uid) async {
    final snapshot = await _doc(uid).get();
    final data = snapshot.data();
    return data == null ? null : UserProfileModel.fromMap(uid, data);
  }

  @override
  Future<void> updateProfile(String uid, UserProfileModel profile) =>
      _doc(uid).update({...profile.toMap(), 'updatedAt': FieldValue.serverTimestamp()});

  @override
  Future<String?> pickPhoto() async {
    final image = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 320,
      maxHeight: 320,
      imageQuality: 80,
    );
    if (image == null) return null;
    final bytes = await image.readAsBytes();
    if (bytes.length > _maxPhotoBytes) throw const ValidationFailure(FailureCode.imageTooLarge);
    return 'data:image/jpeg;base64,${base64Encode(bytes)}';
  }
}
