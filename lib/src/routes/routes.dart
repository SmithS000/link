import 'package:flutter/material.dart';
import 'package:link/src/layout/main_layout.dart';
import 'package:link/src/screens/auth/login_page.dart';
import 'package:link/src/screens/auth/registration_page.dart';
import 'package:link/src/screens/discover/discover.dart';
import 'package:link/src/screens/eventDetails/event_details_page.dart';
import 'package:link/src/screens/home/home_page.dart';
import 'package:link/src/screens/notifications/notifications.dart';
import 'package:link/src/screens/notifications/reminder_page.dart';
import 'package:link/src/screens/settings/settings_page.dart';

class Routes {
  static const String login = "/login";
  static const String register = "/register";
  static const String layout = "/main_layout";
  static const String home = "/home";
  static const String details = "/details";
  static const String discover = "/discover";
  static const String settings = "/settings";
  static const String notification = "/notification";
  static const String reminder = "/reminder";

  static Map<String, WidgetBuilder> get getRoutes => {
    login: (context) => const LoginPage(),
    register: (context) => const RegisterPage(),
    layout: (context) => const MainLayout(),
    home: (context) => const HomePage(),
    discover: (context) => const Discover(),
    settings: (context) => const SettingsPage(),
    notification: (context) => const Notifications(),
    reminder: (context) => const ReminderPage(),
  };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.details:
        final args = settings.arguments as EventDetailsPage;
        return MaterialPageRoute(
          builder: (_) => EventDetailsPage(event: args.event),
        );
      // case Routes.reminder:
      //   final args = settings.arguments as ReminderPage;
      //   return MaterialPageRoute(
      //     builder: (_) => ReminderPage(reminderModel: args.reminderModel),
      //   );
      default:
        return MaterialPageRoute(builder: (_) => const HomePage());
    }
  }
}
