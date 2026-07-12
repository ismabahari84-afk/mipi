import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ── Primary gradient ──────────────────────────────────────
  static const Color primary = Color(0xFF4F7CFF);
  static const Color primaryLight = Color(0xFF6AA8FF);
  static const Color primaryDark = Color(0xFF3A5FD9);

  // ── Light mode ────────────────────────────────────────────
  static const Color background = Color(0xFFF5F7FB);
  static const Color surface = Colors.white;

  // ── Dark mode ─────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0F1117);
  static const Color darkSurface = Color(0xFF1C1F2E);
  static const Color darkCard = Color(0xFF252836);

  // ── Text ──────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1D3B);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textHint = Color(0xFFB0B8C1);

  // ── Dark text ─────────────────────────────────────────────
  static const Color darkTextPrimary = Color(0xFFF0F2FF);
  static const Color darkTextSecondary = Color(0xFF9CA3AF);

  // ── Accent ────────────────────────────────────────────────
  static const Color gold = Color(0xFFFFD166);
  static const Color pink = Color(0xFFFF6B9D);
  static const Color green = Color(0xFF06D6A0);
  static const Color purple = Color(0xFFB388FF);
  static const Color orange = Color(0xFFFF9F43);

  // ── Skill card backgrounds ────────────────────────────────
  static const Color cardBlue = Color(0xFFDCEEFF);
  static const Color cardGreen = Color(0xFFD4F5EC);
  static const Color cardPurple = Color(0xFFEDE0FF);
  static const Color cardYellow = Color(0xFFFFF3CD);
  static const Color cardPink = Color(0xFFFFE0EC);
  static const Color cardOrange = Color(0xFFFFEDD5);
  static const Color cardTeal = Color(0xFFD0F4F0);
  static const Color cardMint = Color(0xFFE0FFF4);
  static const Color cardBrown = Color(0xFFF5E6D3);

  // ── Glassmorphism ─────────────────────────────────────────
  static const Color glassWhite = Color(0xCCFFFFFF);
  static const Color glassBorder = Color(0x33FFFFFF);

  // ── Shadow ────────────────────────────────────────────────
  static const Color shadow = Color(0x1A4F7CFF);

  // ── Context-aware helpers ─────────────────────────────────

  /// Background utama — putih di light, gelap di dark
  static Color bg(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkBackground
      : background;

  /// Surface card — putih di light, abu gelap di dark
  static Color surf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkSurface : surface;

  /// Card lebih dalam — untuk nested card di dark mode
  static Color card(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkCard : surface;

  /// Teks utama
  static Color txtPrimary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkTextPrimary
      : textPrimary;

  /// Teks sekunder
  static Color txtSecondary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkTextSecondary
      : textSecondary;

  /// Shadow — lebih transparan di dark mode
  static Color shadowOf(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.black.withValues(alpha: 0.3)
      : shadow;

  /// Divider / border tipis
  static Color divider(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? Colors.white.withValues(alpha: 0.08)
      : const Color(0xFFE5E7EB);
}
