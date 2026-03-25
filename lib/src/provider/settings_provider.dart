import 'package:flutter/material.dart';
import 'package:link/src/helpers/shared_preferences.dart';

class SettingsProvider with ChangeNotifier {
  bool _isDarkMode = false;
  String _language = "en";

  final AppPreferences _prefs;

  SettingsProvider(this._prefs) {
    _loadSettings();
  }

  bool get isDarkMode => _isDarkMode;
  String get language => _language;

  void _loadSettings() {
    _isDarkMode = _prefs.getDarkMode();
    _language = _prefs.getLanguage();
    notifyListeners();
  }

  Future<void> setDarkMode(bool value) async {
    _isDarkMode = value;
    notifyListeners();
    await _prefs.setDarkMode(value);
  }

  Future<void> setLanguage(String lang) async {
    _language = lang;
    notifyListeners();
    await _prefs.setLanguage(lang);
  }
}