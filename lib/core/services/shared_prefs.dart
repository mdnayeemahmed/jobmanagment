import 'package:shared_preferences/shared_preferences.dart';

/// Small wrapper around [SharedPreferences] so callers never touch raw keys twice.
class SharedPrefs {
  SharedPrefs(this._prefs);
  final SharedPreferences _prefs;

  static const _kLanguage = 'app_language';

  String? get language => _prefs.getString(_kLanguage);
  Future<void> saveLanguage(String code) => _prefs.setString(_kLanguage, code);

  String? getString(String key) => _prefs.getString(key);
  Future<void> setString(String key, String value) => _prefs.setString(key, value);
}
