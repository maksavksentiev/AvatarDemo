import 'package:flutter/material.dart';

/// Centralized color palette for the app.
/// Use these constants instead of hardcoded Colors.* values.
abstract final class AppColors {
  AppColors._();

  // Primary palette
  static const Color primary = Color(0xFF000000);
  static const Color primaryLight = Color(0xFF1A1A1A);
  static const Color accent = Color(0xFF2563EB);

  // Neutral grays
  static const Color background = Color(0xFFFFFFFF);
  static const Color surface = Color(0xFFF9FAFB);
  static const Color surfaceVariant = Color(0xFFF3F4F6);
  static const Color border = Color(0xFFE5E7EB);
  static const Color borderLight = Color(0xFFF3F4F6);
  static const Color divider = Color(0xFFD1D5DB);

  // Text
  static const Color textPrimary = Color(0xFF000000);
  static const Color textSecondary = Color(0xFF374151);
  static const Color textTertiary = Color(0xFF6B7280);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textOnDarkSecondary = Color(0xE6FFFFFF);

  // Overlay
  static const Color overlayStart = Color(0x00000000);
  static const Color overlayMid = Color(0xB3000000);
  static const Color overlayEnd = Color(0xE6000000);

  // States
  static const Color selectedBorder = accent;
  static const Color placeholder = Color(0xFFF3F4F6);
  static const Color error = Color(0xFF9CA3AF);
  static const Color loading = Color(0xFFE5E7EB);
}
