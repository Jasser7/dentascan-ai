import 'package:flutter/material.dart';

/// Shared visual identity for the medical app family.
class AppTheme {
  static const Color bg = Color(0xFF0A1521);
  static const Color surface = Color(0xFF14232F);
  static const Color surfaceAlt = Color(0xFF1A2C3A);
  static const Color line = Color(0x1FFFFFFF);
  static const Color primary = Color(0xFF2FBFA8);
  static const Color accent = Color(0xFF7AA7FF);
  static const Color amber = Color(0xFFE9B872);
  static const Color danger = Color(0xFFE77A7A);
  static const Color text = Color(0xFFEAF2F8);
  static const Color muted = Color(0xFF93A7B8);

  static const LinearGradient screen = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0C1A27), Color(0xFF0A1521), Color(0xFF08111B)],
  );

  static const LinearGradient brand = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2FBFA8), Color(0xFF3A9BB8)],
  );

  static ThemeData theme() {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: bg,
      colorScheme: base.colorScheme.copyWith(
        primary: primary,
        secondary: accent,
        surface: surface,
        onSurface: text,
      ),
      textTheme: base.textTheme
          .apply(fontFamily: 'Tajawal', bodyColor: text, displayColor: text)
          .copyWith(
            displaySmall: const TextStyle(decoration: TextDecoration.none, 
                fontSize: 30, fontWeight: FontWeight.w700, color: text, height: 1.25),
            headlineMedium: const TextStyle(decoration: TextDecoration.none, 
                fontSize: 23, fontWeight: FontWeight.w700, color: text, height: 1.3),
            titleLarge: const TextStyle(decoration: TextDecoration.none, 
                fontSize: 18, fontWeight: FontWeight.w700, color: text),
            bodyLarge: const TextStyle(decoration: TextDecoration.none, fontSize: 16, color: text, height: 1.55),
            bodyMedium: const TextStyle(decoration: TextDecoration.none, fontSize: 14, color: muted, height: 1.55),
            labelLarge: const TextStyle(decoration: TextDecoration.none, fontSize: 15, fontWeight: FontWeight.w700),
          ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        foregroundColor: text,
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: surfaceAlt,
        contentTextStyle: TextStyle(decoration: TextDecoration.none, color: text, fontFamily: 'Tajawal'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
