import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const _themeKey = 'theme';
  static const _langKey = 'language';
  static const _loginKey = 'lastLogin';

  Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_themeKey, isDark);
  }

  Future<bool> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_themeKey) ?? false;
  }

  Future<void> saveLanguage(String lang) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, lang);
  }

  Future<String> loadLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_langKey) ?? 'uk';
  }

  Future<void> saveLastLogin(DateTime date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_loginKey, date.toIso8601String());
  }

  Future<DateTime?> loadLastLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final str = prefs.getString(_loginKey);
    return str != null ? DateTime.tryParse(str) : null;
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}