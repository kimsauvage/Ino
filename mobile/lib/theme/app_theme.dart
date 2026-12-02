import 'package:flutter/material.dart';

/// Ino design system.
///
/// Clean, neutral-modern, chat-first (inspired by the Muse app).
/// Palette: deep navy surfaces + warm amber accent.
class AppColors {
  AppColors._();

  // Brand
  static const Color navy = Color(0xFF12233F); // deep navy (primary)
  static const Color navyDark = Color(0xFF0B1729); // darkest navy
  static const Color navyLight = Color(0xFF1E3A5F); // lighter navy
  static const Color amber = Color(0xFFE8A33D); // warm amber accent
  static const Color amberDark = Color(0xFFC97F1A);

  // Light theme
  static const Color lightBackground = Color(0xFFF6F7F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFEFF1F4);
  static const Color lightText = Color(0xFF14181F);
  static const Color lightTextSecondary = Color(0xFF6B7280);
  static const Color lightBorder = Color(0xFFE3E6EA);

  // Dark theme
  static const Color darkBackground = Color(0xFF0E1526);
  static const Color darkSurface = Color(0xFF182238);
  static const Color darkSurfaceMuted = Color(0xFF1F2C47);
  static const Color darkText = Color(0xFFF2F4F7);
  static const Color darkTextSecondary = Color(0xFF9AA5B8);
  static const Color darkBorder = Color(0xFF2A3A57);

  // Chat bubbles
  static const Color userBubble = navy;
  static const Color userBubbleText = Colors.white;
  static const Color agentBubbleLight = lightSurfaceMuted;
  static const Color agentBubbleDark = darkSurfaceMuted;

  // Status
  static const Color online = Color(0xFF34C77B);
  static const Color danger = Color(0xFFD64545);
}

/// Shared dimensions.
class AppRadius {
  AppRadius._();

  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double bubble = 18;
}

/// App themes (light + dark).
class AppTheme {
  AppTheme._();

  static const String? _fontFamily = null; // default system font (no network fonts)

  static ThemeData get lightTheme {
    const scheme = ColorScheme.light(
      primary: AppColors.navy,
      onPrimary: Colors.white,
      secondary: AppColors.amber,
      onSecondary: AppColors.navyDark,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightText,
      error: AppColors.danger,
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: AppColors.lightBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.lightSurface,
        foregroundColor: AppColors.lightText,
        elevation: 0,
        centerTitle: false,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.lightSurface,
        selectedItemColor: AppColors.navy,
        unselectedItemColor: AppColors.lightTextSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardTheme(
        color: AppColors.lightSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: const BorderSide(color: AppColors.lightBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSurfaceMuted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.navy,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.navy,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.lightText,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.lightText,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.lightText,
        ),
        bodyMedium: TextStyle(fontSize: 15, color: AppColors.lightText),
        bodySmall: TextStyle(fontSize: 13, color: AppColors.lightTextSecondary),
      ),
    );
  }

  static ThemeData get darkTheme {
    const scheme = ColorScheme.dark(
      primary: AppColors.amber,
      onPrimary: AppColors.navyDark,
      secondary: AppColors.amber,
      onSecondary: AppColors.navyDark,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkText,
      error: AppColors.danger,
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: _fontFamily,
      scaffoldBackgroundColor: AppColors.darkBackground,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkSurface,
        foregroundColor: AppColors.darkText,
        elevation: 0,
        centerTitle: false,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedItemColor: AppColors.amber,
        unselectedItemColor: AppColors.darkTextSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      cardTheme: CardTheme(
        color: AppColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: const BorderSide(color: AppColors.darkBorder),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurfaceMuted,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          borderSide: BorderSide.none,
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.amber,
          foregroundColor: AppColors.navyDark,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.amber,
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: AppColors.darkText,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.darkText,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.darkText,
        ),
        bodyMedium: TextStyle(fontSize: 15, color: AppColors.darkText),
        bodySmall: TextStyle(fontSize: 13, color: AppColors.darkTextSecondary),
      ),
    );
  }
}

/// Bubble styling helpers (shared by [MessageBubble]).
class BubbleStyle {
  BubbleStyle._();

  /// Border radius for a user (right-aligned) bubble.
  static const BorderRadius user = BorderRadius.only(
    topLeft: Radius.circular(AppRadius.bubble),
    topRight: Radius.circular(AppRadius.bubble),
    bottomLeft: Radius.circular(AppRadius.bubble),
    bottomRight: Radius.circular(4),
  );

  /// Border radius for an agent (left-aligned) bubble.
  static const BorderRadius agent = BorderRadius.only(
    topLeft: Radius.circular(AppRadius.bubble),
    topRight: Radius.circular(AppRadius.bubble),
    bottomLeft: Radius.circular(4),
    bottomRight: Radius.circular(AppRadius.bubble),
  );
}
