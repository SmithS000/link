import 'package:flutter/widgets.dart';
import 'package:link/src/layout/main_layout.dart';
import 'package:link/src/screens/home/home_page.dart';
import 'package:link/src/screens/settings/settings_page.dart';

class Routes {
  static const String layout = "/main_layout";
  static const String home = "/home";
  static const String settings = "/settings";

  static Map<String, WidgetBuilder> get getRoutes => {
    layout: (context) => const MainLayout(),
    home: (context) => const HomePage(),
    settings: (context) => const SettingsPage(),
  };
}
