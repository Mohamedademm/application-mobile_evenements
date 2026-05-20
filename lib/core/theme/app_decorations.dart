import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

/// BoxDecorations, shadows et gradients prêts à l'emploi.
class AppDecorations {
  AppDecorations._();

  // ── Cartes standard ──────────────────────────────────────────────────────
  static BoxDecoration card({required bool isDark}) => BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          width: 1,
        ),
      );

  // ── Glassmorphisme ───────────────────────────────────────────────────────
  static BoxDecoration glass({required bool isDark}) => BoxDecoration(
        color: isDark ? AppColors.glassDark : AppColors.glassLight,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: Colors.white.withValues(alpha: isDark ? 0.08 : 0.4),
          width: 1,
        ),
      );

  // ── Gradient primary (boutons, appbar) ───────────────────────────────────
  static const BoxDecoration gradientPrimary = BoxDecoration(
    gradient: AppColors.primaryGradient,
    borderRadius: BorderRadius.all(Radius.circular(AppRadius.md)),
  );

  // ── Gradient accent ──────────────────────────────────────────────────────
  static const BoxDecoration gradientAccent = BoxDecoration(
    gradient: AppColors.accentGradient,
    borderRadius: BorderRadius.all(Radius.circular(AppRadius.card)),
  );

  // ── Splash / Login background ────────────────────────────────────────────
  static BoxDecoration splashBackground({required bool isDark}) =>
      BoxDecoration(
        gradient: isDark
            ? AppColors.splashGradientDark
            : AppColors.splashGradientLight,
      );

  // ── Shadows ──────────────────────────────────────────────────────────────
  static List<BoxShadow> shadowLow({required bool isDark}) => [
        BoxShadow(
          color: isDark
              ? Colors.black.withValues(alpha: 0.3)
              : Colors.black.withValues(alpha: 0.06),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> shadowMedium({required bool isDark}) => [
        BoxShadow(
          color: isDark
              ? Colors.black.withValues(alpha: 0.4)
              : Colors.black.withValues(alpha: 0.1),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];

  static List<BoxShadow> shadowHigh({required bool isDark}) => [
        BoxShadow(
          color: isDark
              ? Colors.black.withValues(alpha: 0.5)
              : Colors.black.withValues(alpha: 0.15),
          blurRadius: 24,
          offset: const Offset(0, 8),
        ),
      ];

  // ── Badge / Pill colorés ──────────────────────────────────────────────────
  static BoxDecoration pill({required Color color, double opacity = 0.15}) =>
      BoxDecoration(
        color: color.withValues(alpha: opacity),
        borderRadius: BorderRadius.circular(AppRadius.chip),
      );

  // ── Input glassmorphique (Login) ──────────────────────────────────────────
  static BoxDecoration inputGlass({required bool isDark}) => BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.06)
            : Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: Colors.white.withValues(alpha: isDark ? 0.1 : 0.5),
          width: 1,
        ),
      );

  // ── BottomNav bar ─────────────────────────────────────────────────────────
  static BoxDecoration bottomNav({required bool isDark}) => BoxDecoration(
        color: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        border: Border(
          top: BorderSide(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
            width: 1,
          ),
        ),
      );
}
