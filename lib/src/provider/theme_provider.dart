import 'package:flutter/material.dart';
import 'package:link/src/theme/theme.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData _themeData = lightmode;

  ThemeData get theme => _themeData;

  bool get isdarkmode => _themeData == darkmode;

  void themeToggler(bool value) {
    _themeData = value ? darkmode : lightmode;
    notifyListeners();
  }
}
