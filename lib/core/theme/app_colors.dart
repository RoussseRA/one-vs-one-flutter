import 'package:flutter/material.dart';

/// One vs One brand color palette.
/// Mirrors colors_and_type.css from the design export.
abstract final class AppColors {
  // ── Brand ──────────────────────────────────────────────────────────
  static const brandNavy   = Color(0xFF032272);
  static const brandNavyDk = Color(0xFF003366);
  static const brandOrange = Color(0xFFF89134);
  static const brandRed    = Color(0xFFFC3017);
  static const brandBlack  = Color(0xFF000000);
  static const brandWhite  = Color(0xFFFFFFFF);

  // ── Neutral ramp ───────────────────────────────────────────────────
  static const neutral50  = Color(0xFFF4F6F8);
  static const neutral100 = Color(0xFFEEF1F5);
  static const neutral200 = Color(0xFFE8ECF1);
  static const neutral300 = Color(0xFFD6DBE3);
  static const neutral400 = Color(0xFF9AA3B2);
  static const neutral500 = Color(0xFF6B7384);
  static const neutral600 = Color(0xFF4A5366);
  static const neutral700 = Color(0xFF2E3647);
  static const neutral800 = Color(0xFF1A2033);
  static const neutral900 = Color(0xFF111827);
  static const neutral950 = Color(0xFF0B1220);

  // ── Court accents ──────────────────────────────────────────────────
  static const courtWood   = Color(0xFFC9823A);
  static const foulYellow  = Color(0xFFFACC15);
  static const successGreen = Color(0xFF16A34A);

  // ── Semantic — light ───────────────────────────────────────────────
  static const lightBg         = neutral50;
  static const lightBgElevated = brandWhite;
  static const lightBgSunk     = neutral100;
  static const lightFg         = Color(0xFF111827);
  static const lightFgMuted    = neutral600;
  static const lightFgSubtle   = neutral400;
  static const lightBorder     = neutral200;
  static const lightBorderStrong = neutral300;
  static const lightPrimaryTint  = Color(0xFFE7EBF5);
  static const lightMuted        = neutral200;
  static const lightGlass        = Color(0xB8FFFFFF); // rgba(255,255,255,0.72)

  // ── Semantic — dark ────────────────────────────────────────────────
  static const darkBg          = neutral950;
  static const darkBgElevated  = neutral900;
  static const darkBgSunk      = Color(0xFF070C17);
  static const darkFg          = Color(0xFFF3F4F6);
  static const darkFgMuted     = Color(0xFF9AA3B2);
  static const darkFgSubtle    = Color(0xFF6B7384);
  static const darkBorder      = Color(0xFF1E2638);
  static const darkBorderStrong = Color(0xFF2A3348);
  static const darkPrimaryTint  = Color(0xFF14204A);
  static const darkAccent       = Color(0xFFFF9A4D);
  static const darkPrimary      = Color(0xFF3B57B8); // lighter navy for dark mode contrast
  static const darkError        = Color(0xFFFF4D36); // lighter red for dark mode contrast
  static const darkGlass        = Color(0xA6111827); // rgba(17,24,39,0.65)

  // ── Semantic convenience aliases ───────────────────────────────────
  static const primaryTint = lightPrimaryTint;

  // ── State colors ────────────────────────────────────────────────────
  static const error   = brandRed;
  static const warning = foulYellow;
  static const success = successGreen;
  static const info    = Color(0xFF3B82F6);
}
