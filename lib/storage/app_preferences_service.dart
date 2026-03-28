import 'package:shared_preferences/shared_preferences.dart';

class AppPreferencesService {
  AppPreferencesService(this._preferences);

  final SharedPreferences _preferences;

  static const String _languageKey = 'language';
  static const String _darkModeKey = 'dark_mode';
  static const String _tokenKey = 'token';

  String get language => _preferences.getString(_languageKey) ?? 'en';

  bool get isDarkModeEnabled => _preferences.getBool(_darkModeKey) ?? false;

  String? get token => _preferences.getString(_tokenKey);

  Future<bool> setLanguage(String value) {
    return _preferences.setString(_languageKey, value);
  }

  Future<bool> setDarkMode(bool value) {
    return _preferences.setBool(_darkModeKey, value);
  }

  Future<bool> setToken(String value) {
    return _preferences.setString(_tokenKey, value);
  }

  Future<bool> clearToken() {
    return _preferences.remove(_tokenKey);
  }
}
