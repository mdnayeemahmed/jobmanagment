import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jobmanagment/core/services/shared_prefs.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._prefs) : super(Locale(_prefs.language ?? 'en'));
  final SharedPrefs _prefs;

  Future<void> setLocale(String code) async {
    await _prefs.saveLanguage(code);
    emit(Locale(code));
  }
}
