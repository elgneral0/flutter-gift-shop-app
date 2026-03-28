import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  static const String _languageKey = 'language';
  static const String _darkModeKey = 'dark_mode';
  static const String _tokenKey = 'token';

  static Future<void> setLanguage(String value) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_languageKey, value);
  }

  static Future<String> getLanguage() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_languageKey) ?? 'en';
  }

  static Future<void> setDarkMode(bool value) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_darkModeKey, value);
  }

  static Future<bool> getDarkMode() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_darkModeKey) ?? false;
  }

  static Future<void> setToken(String value) async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.setString(_tokenKey, value);
  }

  static Future<String?> getToken() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(_tokenKey);
  }

  static Future<void> removeToken() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.remove(_tokenKey);
  }

  static Future<void> clearAll() async {
    final SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();
  }
}
