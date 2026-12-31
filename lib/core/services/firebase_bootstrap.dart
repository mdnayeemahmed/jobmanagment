import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:jobmanagment/firebase_options.dart';

/// Starts Firebase with the project in `firebase_options.dart`.
/// With `--dart-define=USE_EMULATOR=true` the app talks to local emulators instead.
Future<void> initFirebase() async {
  final options = DefaultFirebaseOptions.currentPlatform;
  await Firebase.initializeApp(options: options);

  const forced = bool.fromEnvironment('USE_EMULATOR');
  if (!forced && !options.projectId.startsWith('demo-')) return;

  const override = String.fromEnvironment('EMULATOR_HOST');
  final host = override.isNotEmpty
      ? override
      : (!kIsWeb && defaultTargetPlatform == TargetPlatform.android ? '10.0.2.2' : 'localhost');
  await FirebaseAuth.instance.useAuthEmulator(host, 9099);
  FirebaseFirestore.instance.useFirestoreEmulator(host, 8080);
}
