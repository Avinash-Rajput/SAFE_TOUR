import 'package:flutter/material.dart';

abstract class AppColors {
  // ── Backgrounds ──────────────────────────────────────────
  static const Color background  = Color(0xFF0A0A0F);
  static const Color surface     = Color(0xFF13131A);
  static const Color surfaceElevated = Color(0xFF1C1C26);

  // ── Brand ────────────────────────────────────────────────
  static const Color primary     = Color(0xFF00E5A0); // Emergency green
  static const Color primaryDark = Color(0xFF00B87A);

  // ── Safety Zone Colors ───────────────────────────────────
  static const Color safe        = Color(0xFF34C759); // Green zones
  static const Color moderate    = Color(0xFFFF9500); // Orange zones
  static const Color avoid       = Color(0xFFFF3B30); // Red zones
  static const Color unknown     = Color(0xFF3A3A4A); // No data zones

  // ── Actions ──────────────────────────────────────────────
  static const Color danger      = Color(0xFFFF3B30); // SOS red
  static const Color warning     = Color(0xFFFF9500);
  static const Color success     = Color(0xFF34C759);

  // ── Text ─────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E8E9A);
  static const Color textDisabled  = Color(0xFF4A4A5A);

  // ── Utility ──────────────────────────────────────────────
  static const Color divider     = Color(0xFF2A2A3A);
  static const Color transparent = Colors.transparent;
}
