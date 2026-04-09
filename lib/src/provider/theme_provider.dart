import 'package:flutter/material.dart';
import 'package:link/src/helpers/shared_preferences.dart';
import 'package:link/src/theme/theme.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightmode;
  bool _isDarkMode = false;

  ThemeData get theme => _themeData;
  bool get isDarkMode => _isDarkMode;

  Future<void> loadTheme() async {
    final prefs = await AppPreferences.getInstance();
    _isDarkMode = prefs.getDarkMode();

    _themeData = _isDarkMode ? darkmode : lightmode;
    notifyListeners();
  }

  Future<void> themeToggler(bool value) async {
    _isDarkMode = value;
    _themeData = value ? darkmode : lightmode;

    notifyListeners();

    final prefs = await AppPreferences.getInstance();
    await prefs.setDarkMode(value);
  }
}