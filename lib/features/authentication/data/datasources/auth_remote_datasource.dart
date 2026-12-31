import 'package:firebase_auth/firebase_auth.dart';
import 'package:jobmanagment/core/services/shared_prefs.dart';
import 'package:jobmanagment/features/authentication/data/models/app_user_model.dart';

abstract class AuthRemoteDataSource {
  Stream<AppUserModel?> watchUser();
  Future<AppUserModel> signIn(String email, String password);
  Future<AppUserModel> signUp(String name, String email, String password);
  Future<void> sendEmailVerification();
  Future<AppUserModel?> refreshUser();
  Future<void> sendPasswordReset(String email);
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl(this._auth, this._prefs);
  final FirebaseAuth _auth;
  final SharedPrefs _prefs;

  @override
  Stream<AppUserModel?> watchUser() =>
      _auth.authStateChanges().asyncMap((u) async => u == null ? null : await _toModel(u));

  @override
  Future<AppUserModel> signIn(String email, String password) async {
    final result = await _auth.signInWithEmailAndPassword(email: email, password: password);
    // A fresh token picks up an admin claim granted since the last sign-in.
    return _toModel(result.user!, forceRefresh: true);
  }

  @override
  Future<AppUserModel> signUp(String name, String email, String password) async {
    final result = await _auth.createUserWithEmailAndPassword(email: email, password: password);
    await result.user!.updateDisplayName(name);
    return _toModel(result.user!);
  }

  @override
  Future<void> sendEmailVerification() async => _auth.currentUser?.sendEmailVerification();

  @override
  Future<AppUserModel?> refreshUser() async {
    await _auth.currentUser?.reload();
    final user = _auth.currentUser;
    // The rules read email_verified from the token, so it must be renewed too.
    return user == null ? null : _toModel(user, forceRefresh: true);
  }

  @override
  Future<void> sendPasswordReset(String email) => _auth.sendPasswordResetEmail(email: email);

  @override
  Future<void> signOut() => _auth.signOut();

  /// The role comes from a custom claim that only the project owner can set, and so
  /// does the mark on test accounts, which need no verified e-mail address. The last
  /// known values are cached for offline starts; they only affect which screens show,
  /// since the security rules always check the real claims.
  Future<AppUserModel> _toModel(User user, {bool forceRefresh = false}) async {
    final adminKey = 'is_admin_${user.uid}';
    final testKey = 'is_test_${user.uid}';
    bool isAdmin;
    bool isTestAccount;
    try {
      final token = await user.getIdTokenResult(forceRefresh);
      isAdmin = token.claims?['admin'] == true;
      isTestAccount = token.claims?['testAccount'] == true;
      await _prefs.setString(adminKey, '$isAdmin');
      await _prefs.setString(testKey, '$isTestAccount');
    } on FirebaseAuthException {
      isAdmin = _prefs.getString(adminKey) == 'true';
      isTestAccount = _prefs.getString(testKey) == 'true';
    }
    return AppUserModel(
      uid: user.uid,
      email: user.email ?? '',
      emailVerified: user.emailVerified || isTestAccount,
      isAdmin: isAdmin,
    );
  }
}
