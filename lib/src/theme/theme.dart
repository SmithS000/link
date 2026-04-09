import 'package:flutter/material.dart';
import 'dart:ui';

// --- GLASS LIGHT MODE ---
final ThemeData lightmode = ThemeData(
  brightness: Brightness.light,
  useMaterial3: true,
  // Using a slightly more saturated background so the white glass "pops"
  scaffoldBackgroundColor: Colors.white,

  colorScheme: ColorScheme.light(
    primary: const Color(0xFF5C5A8B),
    onPrimary: const Color(0xFF9575CD),
    secondary: const Color(0xFF9575CD),
    // The "Surface" is the glass base
    surface: Colors.white.withOpacity(0.6), 
    onSurface: const Color(0xFF21005D),
    outline: Colors.white.withOpacity(0.5), // For that thin glass edge
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(color: Color(0xFF21005D), fontSize: 20, fontWeight: FontWeight.w700),
    iconTheme: IconThemeData(color: Color(0xFF21005D)),
  ),

  

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withOpacity(0.4), // Glass input
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.white.withOpacity(0.6)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.white.withOpacity(0.6)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: Color(0xFF6750A4), width: 1.5),
    ),
    labelStyle: const TextStyle(color: Color(0xFF6750A4)),
    prefixIconColor: const Color(0xFF6750A4),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF6750A4).withOpacity(0.8),
      foregroundColor: Colors.white,
      elevation: 0, // Glass usually looks better flat or with very low elevation
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
  ),
);

////////////////////////////////////////////////////////////////////////////////
final ThemeData darkmode = ThemeData(
  brightness: Brightness.dark,
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFF09070E), 

  colorScheme: ColorScheme.dark(
    primary: const Color(0xFFD0BCFF),
    onPrimary: const Color(0xFF381E72),
    secondary: const Color(0xFF5C5A8B) ,
    tertiary:  const Color(0xFF6750A4),
    // Dark glass effect
    surface: Colors.white.withOpacity(0.08), 
    onSurface: Colors.white,  
    outline: Colors.white.withOpacity(0.15),
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(color: Color(0xFFD0BCFF), fontSize: 20, fontWeight: FontWeight.bold),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withOpacity(0.05),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: BorderSide(color: Colors.white.withOpacity(0.1)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(20),
      borderSide: const BorderSide(color: Color(0xFFD0BCFF), width: 1.5),
    ),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD0BCFF).withOpacity(0.15), // Glassy button
      foregroundColor: Colors.white,
      elevation: 0,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.white.withOpacity(0.1)),
      ),
    ),
  ),
);