import 'package:flutter/material.dart';

/// Tous les tokens de couleur de l'application.
/// Usage : AppColors.primary, AppColors.dark.surface, etc.
class AppColors {
  AppColors._();

  // ── Palette principale ──────────────────────────────────────────────────
  static const Color primary = Color(0xFF1A3A5C);
  static const Color primaryVariant = Color(0xFF2563A8);
  static const Color accent = Color(0xFF3B82C4);

  // ── Sémantiques ─────────────────────────────────────────────────────────
  static const Color success = Color(0xFF166534);
  static const Color successBg = Color(0xFFDCFCE7);
  static const Color danger = Color(0xFF991B1B);
  static const Color dangerBg = Color(0xFFFEE2E2);
  static const Color warning = Color(0xFF92400E);
  static const Color warningBg = Color(0xFFFEF9C3);
  static const Color info = Color(0xFF1E40AF);
  static const Color infoBg = Color(0xFFEFF6FF);

  // ── Light Theme ─────────────────────────────────────────────────────────
  static const Color lightBackground = Color(0xFFF1F5F9);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceElevated = Color(0xFFFFFFFF);
  static const Color lightOnSurface = Color(0xFF111827);
  static const Color lightOnSurfaceSub = Color(0xFF6B7280);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightDivider = Color(0xFFF1F5F9);

  // ── Dark Theme ──────────────────────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0F172A);
  static const Color darkSurface = Color(0xFF1E293B);
  static const Color darkSurfaceElevated = Color(0xFF263348);
  static const Color darkOnSurface = Color(0xFFF1F5F9);
  static const Color darkOnSurfaceSub = Color(0xFF94A3B8);
  static const Color darkBorder = Color(0xFF334155);
  static const Color darkDivider = Color(0xFF1E293B);

  // ── Dark accent variants ─────────────────────────────────────────────────
  static const Color darkPrimary = Color(0xFF4A90D9);
  static const Color darkAccent = Color(0xFF60A5FA);
  static const Color darkSuccess = Color(0xFF4ADE80);
  static const Color darkDanger = Color(0xFFF87171);
  static const Color darkWarning = Color(0xFFFCD34D);
  static const Color darkInfo = Color(0xFF93C5FD);

  // ── Glassmorphisme ───────────────────────────────────────────────────────
  static const Color glassLight = Color(0x99FFFFFF); // rgba(255,255,255,0.6)
  static const Color glassDark = Color(0x0FFFFFFF); // rgba(255,255,255,0.06)

  // ── Gradients prédéfinis ─────────────────────────────────────────────────
  static const LinearGradient splashGradientDark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F172A), Color(0xFF1A3A5C)],
  );

  static const LinearGradient splashGradientLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1A3A5C), Color(0xFF2563A8)],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF1A3A5C), Color(0xFF2563A8)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2563A8), Color(0xFF3B82C4)],
  );

  static const LinearGradient darkAppBarGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
  );
}
