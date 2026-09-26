import 'package:flutter/material.dart';

ThemeData buildHearAssistTheme() {
  const navy = Color(0xFF15324B);
  const teal = Color(0xFF087F8C);
  const surface = Color(0xFFF4F7F8);

  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: teal,
      brightness: Brightness.light,
      surface: surface,
    ),
    scaffoldBackgroundColor: surface,
    fontFamily: 'sans',
    textTheme: ThemeData.light().textTheme.copyWith(
          headlineMedium: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w800,
            color: navy,
          ),
          titleLarge:
              const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
          bodyLarge: const TextStyle(fontSize: 17, height: 1.4),
        ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      foregroundColor: navy,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      height: 76,
      backgroundColor: Colors.white,
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
