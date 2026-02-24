import 'package:flutter/material.dart';


  ThemeData lightmode = ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(

      primaryContainer: Colors.grey.withOpacity(0.8),
      primary: Color(0xFFCA529A), 
      onPrimary: Colors.limeAccent,

      secondary: Color(0xFFAB47BC), 
      onSecondary: Colors.white,

      tertiary: Color(0xFF7E57C2), 
      onTertiary: Colors.white,

      error: Color(0xFFB00020),
      onError: Colors.white,

      background: Color(0xFFF6F0FA), 
      onBackground: Color(0xFF1D1B20),

      surface: Colors.white,
      onSurface: Color(0xFF1D1B20),

      surfaceVariant: Color(0xFFE7DDF2),
      onSurfaceVariant: Color(0xFF49454F),

      outline: Color(0xFFCAC4D0),
      shadow: Colors.black,
      inverseSurface: Color(0xFF2B2930),
      onInverseSurface: Colors.white,
      inversePrimary: Color(0xFFD0BCFF),
      
      
      

    ),
  );

  ThemeData darkmode = ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(

      primary: Color(0xFFD0BCFF), 
    onPrimary: Color.fromARGB(255, 202, 139, 4),

    secondary: Color(0xFFCCC2DC),
    onSecondary: Color.fromARGB(255, 10, 170, 74),

    tertiary: Color(0xFFEFB8C8),
    onTertiary: Color(0xFF492532),

    error: Color(0xFFF2B8B5),
    onError: Color(0xFF601410),

    background: Color(0xFF121212),
    onBackground: Colors.white,

    surface: Color(0xFF1E1E1E),
    onSurface: Colors.white,

    surfaceVariant: Color(0xFF49454F),
    onSurfaceVariant: Color(0xFFCAC4D0),

    outline: Color(0xFF938F99),
    shadow: Colors.black,
    inverseSurface: Colors.white,
    onInverseSurface: Colors.black,
    inversePrimary: Color(0xFF6A1B9A),


    primaryContainer: Color.fromARGB(255, 0, 0, 0).withOpacity(0.8)

    ),
  );

  
