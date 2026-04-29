import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Builds the Material [ThemeData] for light and dark modes.
abstract final class AppTheme {
  // ── Typography ─────────────────────────────────────────────────────
  static const _displayFont = 'Oswald';
  static const _bodyFont    = 'Inter';

  static TextTheme _textTheme(Color fg) => TextTheme(
        displayLarge:  TextStyle(fontFamily: _displayFont, fontSize: 57, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.25),
        displayMedium: TextStyle(fontFamily: _displayFont, fontSize: 45, fontWeight: FontWeight.w700, color: fg),
        displaySmall:  TextStyle(fontFamily: _displayFont, fontSize: 36, fontWeight: FontWeight.w700, color: fg),
        headlineLarge: TextStyle(fontFamily: _displayFont, fontSize: 32, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.01 * 32),
        headlineMedium:TextStyle(fontFamily: _displayFont, fontSize: 28, fontWeight: FontWeight.w700, color: fg),
        headlineSmall: TextStyle(fontFamily: _displayFont, fontSize: 24, fontWeight: FontWeight.w700, color: fg),
        titleLarge:    TextStyle(fontFamily: _bodyFont, fontSize: 22, fontWeight: FontWeight.w700, color: fg),
        titleMedium:   TextStyle(fontFamily: _bodyFont, fontSize: 16, fontWeight: FontWeight.w600, color: fg, letterSpacing: 0.15),
        titleSmall:    TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w600, color: fg, letterSpacing: 0.1),
        bodyLarge:     TextStyle(fontFamily: _bodyFont, fontSize: 16, fontWeight: FontWeight.w400, color: fg, letterSpacing: 0.5),
        bodyMedium:    TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w400, color: fg, letterSpacing: 0.25),
        bodySmall:     TextStyle(fontFamily: _bodyFont, fontSize: 12, fontWeight: FontWeight.w400, color: fg, letterSpacing: 0.4),
        labelLarge:    TextStyle(fontFamily: _bodyFont, fontSize: 14, fontWeight: FontWeight.w700, color: fg, letterSpacing: 1.25),
        labelMedium:   TextStyle(fontFamily: _bodyFont, fontSize: 12, fontWeight: FontWeight.w700, color: fg, letterSpacing: 1.25),
        labelSmall:    TextStyle(fontFamily: _bodyFont, fontSize: 11, fontWeight: FontWeight.w700, color: fg, letterSpacing: 1.5),
      );

  // ── Light ──────────────────────────────────────────────────────────
  static ThemeData light() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: const ColorScheme.light(
          primary: AppColors.brandNavy,
          onPrimary: AppColors.brandWhite,
          secondary: AppColors.brandOrange,
          onSecondary: AppColors.brandWhite,
          error: AppColors.error,
          surface: AppColors.lightBgElevated,
          onSurface: AppColors.lightFg,
          surfaceContainerHighest: AppColors.lightBgSunk,
          outline: AppColors.lightBorder,
          outlineVariant: AppColors.lightBorderStrong,
        ),
        scaffoldBackgroundColor: AppColors.lightBg,
        textTheme: _textTheme(AppColors.lightFg),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.lightBgElevated,
          foregroundColor: AppColors.lightFg,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
        ),
        dividerColor: AppColors.lightBorder,
        cardColor: AppColors.lightBgElevated,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.lightBgSunk,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.lightBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.lightBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.brandNavy, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.error),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );

  // ── Dark ───────────────────────────────────────────────────────────
  static ThemeData dark() => ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.darkPrimary,
          onPrimary: AppColors.brandWhite,
          secondary: AppColors.darkAccent,
          onSecondary: AppColors.brandBlack,
          error: AppColors.darkError,
          surface: AppColors.darkBgElevated,
          onSurface: AppColors.darkFg,
          surfaceContainerHighest: AppColors.darkBgSunk,
          outline: AppColors.darkBorder,
          outlineVariant: AppColors.darkBorderStrong,
        ),
        scaffoldBackgroundColor: AppColors.darkBg,
        textTheme: _textTheme(AppColors.darkFg),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.darkBgElevated,
          foregroundColor: AppColors.darkFg,
          elevation: 0,
          scrolledUnderElevation: 0,
          centerTitle: true,
        ),
        dividerColor: AppColors.darkBorder,
        cardColor: AppColors.darkBgElevated,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.darkBgSunk,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.darkBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.darkBorder),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.darkPrimary, width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.darkError),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      );
}
