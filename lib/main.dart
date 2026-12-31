import 'package:flutter/widgets.dart';
import 'package:jobmanagment/app.dart';
import 'package:jobmanagment/core/services/firebase_bootstrap.dart';
import 'package:jobmanagment/injection_container.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initFirebase();
  await initInjection();
  runApp(const App());
}
