import 'package:flutter/material.dart';

class AppColors {
  // ── Primary palette ─────────────────────────────────────────────────────────
  static const Color primary = Color(0xFF0A2463);       // deep navy
  static const Color primaryMid = Color(0xFF1A3A8C);
  static const Color primaryLight = Color(0xFF2B52B8);
  static const Color secondary = Color(0xFF0EA5E9);     // bright sky-blue
  static const Color accent = Color(0xFF48CAE4);        // teal

  // ── Background / Surface ─────────────────────────────────────────────────────
  static const Color background = Color(0xFFEFF6FF);
  static const Color surface = Colors.white;
  static const Color surfaceAlt = Color(0xFFF8FAFF);

  // ── Semantic ─────────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF16A34A);
  static const Color successLight = Color(0xFFDCFCE7);
  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);
  static const Color error = Color(0xFFDC2626);
  static const Color errorLight = Color(0xFFFEE2E2);
  static const Color info = Color(0xFF3B82F6);
  static const Color infoLight = Color(0xFFDBEAFE);

  // ── Text ─────────────────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF0D1B2A);
  static const Color textSecondary = Color(0xFF4B5563);
  static const Color textHint = Color(0xFF9CA3AF);
  static const Color textOnDark = Colors.white;

  // ── Glass ────────────────────────────────────────────────────────────────────
  static const Color glass = Color(0x26FFFFFF);
  static const Color glassBorder = Color(0x40FFFFFF);
  static const Color glassDark = Color(0x1AFFFFFF);

  // ── Gradient helpers ─────────────────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight, Color(0xFF1565C0)],
  );

  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFDCEEFB), Color(0xFFEFF6FF), Color(0xFFE0F2FE)],
  );
}
