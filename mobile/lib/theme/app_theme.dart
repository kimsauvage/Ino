import 'package:flutter/material.dart';

import 'design_tokens.dart';

export 'design_tokens.dart';

/// Ino theme — editorial, minimal, Muse-inspired.
///
/// Warm paper surfaces, warm ink text, hairline borders, one restrained
/// amber accent. Flat almost everywhere: no gradients, no glow, no
/// heavy shadows. Buttons are pills; the composer is a rounded field
/// with a hairline border; titles are tight and bold.
class AppTheme {
  AppTheme._();

  static ThemeData lightTheme({Color accent = DesignTokens.accent}) {
    final scheme = ColorScheme.light(
      primary: DesignTokens.ink,
      onPrimary: DesignTokens.onInk,
      secondary: accent,
      onSecondary: DesignTokens.onAccent,
      tertiary: DesignTokens.inkSecondary,
      surface: DesignTokens.surface,
      onSurface: DesignTokens.ink,
      surfaceContainerHighest: DesignTokens.surfaceMuted,
      onSurfaceVariant: DesignTokens.inkSecondary,
      outline: DesignTokens.hairline,
      outlineVariant: DesignTokens.hairline,
      error: DesignTokens.error,
      onError: DesignTokens.onAccent,
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: DesignTokens.bodyFontFamily,
      scaffoldBackgroundColor: DesignTokens.paper,
      dividerColor: DesignTokens.hairline,
      appBarTheme: AppBarTheme(
        backgroundColor: DesignTokens.paper,
        foregroundColor: DesignTokens.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        toolbarHeight: 64,
        titleTextStyle: DesignTokens.titleLarge,
        iconTheme: const IconThemeData(size: DesignTokens.iconLg),
        actionsIconTheme: const IconThemeData(size: DesignTokens.iconLg),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: DesignTokens.paper,
        selectedItemColor: DesignTokens.ink,
        unselectedItemColor: DesignTokens.inkTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedIconTheme:
            const IconThemeData(size: DesignTokens.iconLg),
        unselectedIconTheme:
            const IconThemeData(size: DesignTokens.iconLg),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: DesignTokens.caption,
        unselectedLabelStyle: DesignTokens.caption,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DesignTokens.paper,
        indicatorColor: DesignTokens.surfaceMuted,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: DesignTokens.ink, size: DesignTokens.iconLg);
          }
          return const IconThemeData(
            color: DesignTokens.inkTertiary,
            size: DesignTokens.iconLg,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.caption
                .copyWith(color: DesignTokens.ink);
          }
          return DesignTokens.caption
              .copyWith(color: DesignTokens.inkTertiary);
        }),
      ),
      cardTheme: CardTheme(
        color: DesignTokens.surface,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusCard),
          side: const BorderSide(color: DesignTokens.hairline),
        ),
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: DesignTokens.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusCard),
          side: const BorderSide(color: DesignTokens.hairline),
        ),
        titleTextStyle: DesignTokens.titleLarge
            .copyWith(color: DesignTokens.ink),
        contentTextStyle: DesignTokens.body
            .copyWith(color: DesignTokens.inkSecondary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignTokens.surface,
        hintStyle: DesignTokens.body
            .copyWith(color: DesignTokens.inkTertiary),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space20,
          vertical: DesignTokens.space16,
        ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(color: DesignTokens.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(color: DesignTokens.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: DesignTokens.inkSecondary,
            width: 1.2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(color: DesignTokens.error),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignTokens.ink,
          foregroundColor: DesignTokens.onInk,
          disabledBackgroundColor: DesignTokens.surfaceMuted,
          disabledForegroundColor: DesignTokens.inkTertiary,
          minimumSize: const Size.fromHeight(56),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(DesignTokens.radiusPill),
          ),
          textStyle: DesignTokens.label.copyWith(fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignTokens.ink,
          side: const BorderSide(color: DesignTokens.hairline),
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(DesignTokens.radiusPill),
          ),
          textStyle: DesignTokens.label.copyWith(fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: DesignTokens.accentInk,
          textStyle: DesignTokens.label,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: DesignTokens.ink,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: DesignTokens.ink,
        foregroundColor: DesignTokens.onInk,
        elevation: 0,
        shape: CircleBorder(),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.onAccent;
          }
          return DesignTokens.surface;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return accent;
          }
          return DesignTokens.hairline;
        }),
        trackOutlineColor:
            const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.ink;
          }
          return Colors.transparent;
        }),
        checkColor:
            const WidgetStatePropertyAll(DesignTokens.onInk),
        side: const BorderSide(color: DesignTokens.hairline, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.space4),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: DesignTokens.surface,
        selectedColor: DesignTokens.accentSoft,
        disabledColor: DesignTokens.surfaceMuted,
        labelStyle: DesignTokens.bodySmall
            .copyWith(color: DesignTokens.ink),
        secondaryLabelStyle: DesignTokens.bodySmall
            .copyWith(color: DesignTokens.accentInk),
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space16,
          vertical: DesignTokens.space12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusPill),
          side: const BorderSide(color: DesignTokens.hairline),
        ),
        side: const BorderSide(color: DesignTokens.hairline),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return DesignTokens.ink;
            }
            return DesignTokens.surface;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return DesignTokens.onInk;
            }
            return DesignTokens.inkSecondary;
          }),
          side: const WidgetStatePropertyAll(
            BorderSide(color: DesignTokens.hairline),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(DesignTokens.radiusPill),
            ),
          ),
        ),
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: DesignTokens.space20,
          vertical: DesignTokens.space8,
        ),
        iconColor: DesignTokens.inkSecondary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DesignTokens.ink,
        contentTextStyle: DesignTokens.body
            .copyWith(color: DesignTokens.onInk),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DesignTokens.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(DesignTokens.radiusCard),
            topRight: Radius.circular(DesignTokens.radiusCard),
          ),
          side: BorderSide(color: DesignTokens.hairline),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: DesignTokens.display
            .copyWith(color: DesignTokens.ink),
        displayMedium: DesignTokens.display
            .copyWith(color: DesignTokens.ink),
        headlineLarge: DesignTokens.headline
            .copyWith(color: DesignTokens.ink),
        headlineMedium: DesignTokens.headline
            .copyWith(color: DesignTokens.ink),
        titleLarge: DesignTokens.titleLarge
            .copyWith(color: DesignTokens.ink),
        titleMedium: DesignTokens.titleMedium
            .copyWith(color: DesignTokens.ink),
        titleSmall: DesignTokens.titleSmall
            .copyWith(color: DesignTokens.ink),
        bodyLarge: DesignTokens.body.copyWith(color: DesignTokens.ink),
        bodyMedium: DesignTokens.body.copyWith(color: DesignTokens.ink),
        bodySmall: DesignTokens.bodySmall
            .copyWith(color: DesignTokens.inkSecondary),
        labelLarge: DesignTokens.label.copyWith(color: DesignTokens.ink),
        labelMedium: DesignTokens.label
            .copyWith(color: DesignTokens.inkSecondary),
        labelSmall: DesignTokens.caption
            .copyWith(color: DesignTokens.inkTertiary),
      ),
    );
  }

  static ThemeData darkTheme({Color accent = DesignTokens.accentDark}) {
    final scheme = ColorScheme.dark(
      primary: DesignTokens.inkDark,
      onPrimary: DesignTokens.onInkDark,
      secondary: accent,
      onSecondary: DesignTokens.onInkDark,
      tertiary: DesignTokens.inkSecondaryDark,
      surface: DesignTokens.surfaceDark,
      onSurface: DesignTokens.inkDark,
      surfaceContainerHighest: DesignTokens.surfaceMutedDark,
      onSurfaceVariant: DesignTokens.inkSecondaryDark,
      outline: DesignTokens.hairlineDark,
      outlineVariant: DesignTokens.hairlineDark,
      error: DesignTokens.errorDark,
      onError: DesignTokens.onInkDark,
    );
    return ThemeData(
      colorScheme: scheme,
      useMaterial3: true,
      fontFamily: DesignTokens.bodyFontFamily,
      scaffoldBackgroundColor: DesignTokens.paperDark,
      dividerColor: DesignTokens.hairlineDark,
      appBarTheme: AppBarTheme(
        backgroundColor: DesignTokens.paperDark,
        foregroundColor: DesignTokens.inkDark,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        toolbarHeight: 64,
        titleTextStyle: DesignTokens.titleLarge,
        iconTheme: const IconThemeData(size: DesignTokens.iconLg),
        actionsIconTheme: const IconThemeData(size: DesignTokens.iconLg),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: DesignTokens.paperDark,
        selectedItemColor: DesignTokens.inkDark,
        unselectedItemColor: DesignTokens.inkTertiaryDark,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        showUnselectedLabels: true,
        selectedIconTheme:
            const IconThemeData(size: DesignTokens.iconLg),
        unselectedIconTheme:
            const IconThemeData(size: DesignTokens.iconLg),
        selectedFontSize: 12,
        unselectedFontSize: 12,
        selectedLabelStyle: DesignTokens.caption,
        unselectedLabelStyle: DesignTokens.caption,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: DesignTokens.paperDark,
        indicatorColor: DesignTokens.surfaceMutedDark,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(
              color: DesignTokens.inkDark,
              size: DesignTokens.iconLg,
            );
          }
          return const IconThemeData(
            color: DesignTokens.inkTertiaryDark,
            size: DesignTokens.iconLg,
          );
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.caption
                .copyWith(color: DesignTokens.inkDark);
          }
          return DesignTokens.caption
              .copyWith(color: DesignTokens.inkTertiaryDark);
        }),
      ),
      cardTheme: CardTheme(
        color: DesignTokens.surfaceDark,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusCard),
          side: const BorderSide(color: DesignTokens.hairlineDark),
        ),
        margin: EdgeInsets.zero,
      ),
      dialogTheme: DialogTheme(
        backgroundColor: DesignTokens.surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusCard),
          side: const BorderSide(color: DesignTokens.hairlineDark),
        ),
        titleTextStyle: DesignTokens.titleLarge
            .copyWith(color: DesignTokens.inkDark),
        contentTextStyle: DesignTokens.body
            .copyWith(color: DesignTokens.inkSecondaryDark),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: DesignTokens.surfaceDark,
        hintStyle: DesignTokens.body
            .copyWith(color: DesignTokens.inkTertiaryDark),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space20,
          vertical: DesignTokens.space16,
        ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide:
              const BorderSide(color: DesignTokens.hairlineDark),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide:
              const BorderSide(color: DesignTokens.hairlineDark),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide: const BorderSide(
            color: DesignTokens.inkSecondaryDark,
            width: 1.2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
          borderSide:
              const BorderSide(color: DesignTokens.errorDark),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DesignTokens.inkDark,
          foregroundColor: DesignTokens.onInkDark,
          disabledBackgroundColor: DesignTokens.surfaceMutedDark,
          disabledForegroundColor: DesignTokens.inkTertiaryDark,
          minimumSize: const Size.fromHeight(56),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(DesignTokens.radiusPill),
          ),
          textStyle: DesignTokens.label.copyWith(fontSize: 15),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DesignTokens.inkDark,
          side: const BorderSide(color: DesignTokens.hairlineDark),
          minimumSize: const Size.fromHeight(56),
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(DesignTokens.radiusPill),
          ),
          textStyle: DesignTokens.label.copyWith(fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          textStyle: DesignTokens.label,
        ),
      ),
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: DesignTokens.inkDark,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: DesignTokens.inkDark,
        foregroundColor: DesignTokens.onInkDark,
        elevation: 0,
        shape: CircleBorder(),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.onInkDark;
          }
          return DesignTokens.surfaceDark;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return accent;
          }
          return DesignTokens.hairlineDark;
        }),
        trackOutlineColor:
            const WidgetStatePropertyAll(Colors.transparent),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return DesignTokens.inkDark;
          }
          return Colors.transparent;
        }),
        checkColor:
            const WidgetStatePropertyAll(DesignTokens.onInkDark),
        side: const BorderSide(
          color: DesignTokens.hairlineDark,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DesignTokens.space4),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: DesignTokens.surfaceDark,
        selectedColor: DesignTokens.accentSoftDark,
        disabledColor: DesignTokens.surfaceMutedDark,
        labelStyle: DesignTokens.bodySmall
            .copyWith(color: DesignTokens.inkDark),
        secondaryLabelStyle: DesignTokens.bodySmall
            .copyWith(color: accent),
        padding: const EdgeInsets.symmetric(
          horizontal: DesignTokens.space16,
          vertical: DesignTokens.space12,
        ),
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusPill),
          side: const BorderSide(color: DesignTokens.hairlineDark),
        ),
        side: const BorderSide(color: DesignTokens.hairlineDark),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return DesignTokens.inkDark;
            }
            return DesignTokens.surfaceDark;
          }),
          foregroundColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return DesignTokens.onInkDark;
            }
            return DesignTokens.inkSecondaryDark;
          }),
          side: const WidgetStatePropertyAll(
            BorderSide(color: DesignTokens.hairlineDark),
          ),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius:
                  BorderRadius.circular(DesignTokens.radiusPill),
            ),
          ),
        ),
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: DesignTokens.space20,
          vertical: DesignTokens.space8,
        ),
        iconColor: DesignTokens.inkSecondaryDark,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DesignTokens.inkDark,
        contentTextStyle: DesignTokens.body
            .copyWith(color: DesignTokens.onInkDark),
        behavior: SnackBarBehavior.floating,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(DesignTokens.radiusMd),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: DesignTokens.surfaceDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(DesignTokens.radiusCard),
            topRight: Radius.circular(DesignTokens.radiusCard),
          ),
          side: BorderSide(color: DesignTokens.hairlineDark),
        ),
      ),
      textTheme: TextTheme(
        displayLarge: DesignTokens.display
            .copyWith(color: DesignTokens.inkDark),
        displayMedium: DesignTokens.display
            .copyWith(color: DesignTokens.inkDark),
        headlineLarge: DesignTokens.headline
            .copyWith(color: DesignTokens.inkDark),
        headlineMedium: DesignTokens.headline
            .copyWith(color: DesignTokens.inkDark),
        titleLarge: DesignTokens.titleLarge
            .copyWith(color: DesignTokens.inkDark),
        titleMedium: DesignTokens.titleMedium
            .copyWith(color: DesignTokens.inkDark),
        titleSmall: DesignTokens.titleSmall
            .copyWith(color: DesignTokens.inkDark),
        bodyLarge: DesignTokens.body
            .copyWith(color: DesignTokens.inkDark),
        bodyMedium: DesignTokens.body
            .copyWith(color: DesignTokens.inkDark),
        bodySmall: DesignTokens.bodySmall
            .copyWith(color: DesignTokens.inkSecondaryDark),
        labelLarge: DesignTokens.label
            .copyWith(color: DesignTokens.inkDark),
        labelMedium: DesignTokens.label
            .copyWith(color: DesignTokens.inkSecondaryDark),
        labelSmall: DesignTokens.caption
            .copyWith(color: DesignTokens.inkTertiaryDark),
      ),
    );
  }
}
