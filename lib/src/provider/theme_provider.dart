import 'package:flutter/material.dart';
import 'package:link/src/helpers/shared_preferences.dart';
import 'package:link/src/theme/theme.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightmode;

  ThemeData get theme => _themeData;

  bool get isDarkMode => _themeData == darkmode;

  /// Load saved theme on app start
  Future<void> loadTheme() async {
    final prefs = await AppPreferences.getInstance();
    final isDark = prefs.getDarkMode();

    _themeData = isDark ? darkmode : lightmode;
    notifyListeners();
  }

  /// Toggle + save theme
  Future<void> themeToggler(bool value) async {
    _themeData = value ? darkmode : lightmode;
    notifyListeners();

    final prefs = await AppPreferences.getInstance();
    await prefs.setDarkMode(value);
  }
}