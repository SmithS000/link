import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static AppPreferences? _instance;
  static SharedPreferences? _prefs;

  AppPreferences._internal();

  /// Singleton instance
  static Future<AppPreferences> getInstance() async {
    if (_instance == null) {
      _instance = AppPreferences._internal();
      _prefs = await SharedPreferences.getInstance();
    }
    return _instance!;
  }

  //keys
  //////////////////////////////////////////////////////////////////////////////
  static const _keyDarkMode = "dark_mode";
  static const _keyLanguage = "language";
  static const _keyNotifications = "notifications";

  // Dark mode
  //////////////////////////////////////////////////////////////////////////////
  bool getDarkMode() => _prefs?.getBool(_keyDarkMode) ?? false;

  Future<void> setDarkMode(bool value) async {
    await _prefs?.setBool(_keyDarkMode, value);
  }

  // Language
  //////////////////////////////////////////////////////////////////////////////
  String getLanguage() => _prefs?.getString(_keyLanguage) ?? "en";

  Future<void> setLanguage(String languageCode) async {
    await _prefs?.setString(_keyLanguage, languageCode);
  }

  // Notifications
  //////////////////////////////////////////////////////////////////////////////
  bool getNotificationsEnabled() =>
      _prefs?.getBool(_keyNotifications) ?? true;

  Future<void> setNotificationsEnabled(bool value) async {
    await _prefs?.setBool(_keyNotifications, value);
  }

  // Clear all preferences
  //////////////////////////////////////////////////////////////////////////////
  Future<void> clearAll() async {
    await _prefs?.clear();
  }
} 