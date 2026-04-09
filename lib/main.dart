import 'package:flutter/material.dart';
import 'package:link/src/provider/auth_provider.dart';
import 'package:link/src/provider/bookmark_provider.dart';
import 'package:link/src/provider/category_provider.dart';
import 'package:link/src/provider/event_provider.dart';
import 'package:link/src/provider/nav_provider.dart';
import 'package:link/src/provider/reminder_provider.dart';
import 'package:link/src/provider/theme_provider.dart';
import 'package:link/src/provider/type_provider.dart';
import 'package:link/src/provider/user_provider.dart';
import 'package:link/src/routes/routes.dart';
import 'package:link/src/widgets/auth_gate.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
       ChangeNotifierProvider(create: (context) =>  NavProvider()),
       ChangeNotifierProvider(create: (context) =>  AuthProvider()),
       ChangeNotifierProvider(create: (context) =>  ProfileProvider()),
       ChangeNotifierProvider(create: (context) => ThemeProvider()),
       ChangeNotifierProvider(create: (context) => EventProvider()),
       ChangeNotifierProvider(create: (context) =>  ReminderProvider()..init()),
       ChangeNotifierProvider(create: (context) =>  CategoryProvider()),
       ChangeNotifierProvider(create: (context) =>  TypeProvider()),
       ChangeNotifierProvider(create: (context) =>  BookmarkProvider()),
       
      ],
      child: const Link(),
     )
  );
}

class Link extends StatelessWidget {
  const Link({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Provider.of<ThemeProvider>(context).theme,
      
      home: AuthGate(),
      
      routes: Routes.getRoutes,
      onGenerateRoute: Routes.onGenerateRoute,
    );
  }
}
