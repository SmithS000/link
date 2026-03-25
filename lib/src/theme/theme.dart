import 'package:flutter/material.dart';

ThemeData lightmode = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,

  scaffoldBackgroundColor: const Color(0xFFF3E5F5),

  colorScheme: ColorScheme.light(
    primary: const Color(0xFF7B1FA2),
    secondary: const Color(0xFFBA68C8),
    tertiary: const Color(0xFF9575CD),

    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onTertiary: Colors.white,

    background: const Color(0xFFF3E5F5),
    onBackground: Colors.black,

    surface: Colors.white.withOpacity(0.25), // GLASS EFFECT
    onSurface: Colors.black,

    primaryContainer: Colors.white.withOpacity(0.2),
    surfaceVariant: Colors.white.withOpacity(0.15),

    outline: Colors.white.withOpacity(0.4),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
  ),

  // cardTheme: CardTheme(
  //   color: Colors.white.withOpacity(0.2),
  //   elevation: 0,
  //   shape: RoundedRectangleBorder(
  //     borderRadius: BorderRadius.circular(20),
  //   ),
  // ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7B1FA2).withOpacity(0.8),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  ),
);

ThemeData darkmode = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,

  scaffoldBackgroundColor: const Color(0xFF0D0B1A),

  colorScheme: ColorScheme.dark(
    primary: const Color(0xFFD0BCFF),
    secondary: const Color(0xFFB388FF),
    tertiary: const Color(0xFF7C4DFF),

    onPrimary: Colors.black,
    onSecondary: Colors.black,

    background: const Color(0xFF0D0B1A),
    onBackground: Colors.white,

    surface: Colors.white.withOpacity(0.08), // GLASS
    onSurface: Colors.white,

    primaryContainer: Colors.white.withOpacity(0.1),
    surfaceVariant: Colors.white.withOpacity(0.05),

    outline: Colors.white.withOpacity(0.2),
  ),

  appBarTheme: AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
  ),

  // cardTheme: CardTheme(
  //   color: Colors.white.withOpacity(0.08),
  //   elevation: 0,
  //   shape: RoundedRectangleBorder(
  //     borderRadius: BorderRadius.circular(20),
  //   ),
  // ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF7C4DFF).withOpacity(0.7),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    ),
  ),
);



//add behind widget to give transparency
// BackdropFilter(
//   filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
//   child: Container(
//     decoration: BoxDecoration(
//       color: Colors.white.withOpacity(0.1),
//       borderRadius: BorderRadius.circular(20),
//       border: Border.all(color: Colors.white.withOpacity(0.2)),
//     ),
//     child: child,
//   ),
// )