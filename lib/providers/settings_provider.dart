import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Pengaturan aplikasi yang disimpan di shared_preferences.
class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._prefs);

  final SharedPreferences _prefs;

  static const _keyDarkMode = 'is_dark_mode';
  static const _keyDefaultTag = 'default_tag';

  bool get isDarkMode => _prefs.getBool(_keyDarkMode) ?? false;
  String get defaultTag => _prefs.getString(_keyDefaultTag) ?? 'flutter';

  Future<void> setDarkMode(bool value) async {
    await _prefs.setBool(_keyDarkMode, value);
    notifyListeners();
  }

  Future<void> setDefaultTag(String tag) async {
    await _prefs.setString(_keyDefaultTag, tag);
    notifyListeners();
  }
}
