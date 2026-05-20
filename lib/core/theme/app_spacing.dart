/// Constantes d'espacement sémantiques.
/// Usage : AppSpacing.md, AppSpacing.lg, etc.
class AppSpacing {
  AppSpacing._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double base = 16.0;
  static const double lg = 20.0;
  static const double xl = 24.0;
  static const double xxl = 32.0;
  static const double xxxl = 48.0;
}

/// Constantes de border radius.
class AppRadius {
  AppRadius._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double card = 16.0;
  static const double lg = 20.0;
  static const double chip = 24.0;
  static const double circle = 999.0;
}

/// Constantes d'élévation (shadow).
class AppElevation {
  AppElevation._();

  static const double none = 0.0;
  static const double low = 1.0;
  static const double medium = 2.0;
  static const double high = 4.0;
  static const double top = 8.0;
}

/// Durées d'animation standard.
class AppDuration {
  AppDuration._();

  static const Duration micro = Duration(milliseconds: 120);
  static const Duration short = Duration(milliseconds: 250);
  static const Duration medium = Duration(milliseconds: 500);
  static const Duration long = Duration(milliseconds: 800);
  static const Duration xlong = Duration(milliseconds: 1200);
  static const Duration loop = Duration(milliseconds: 1500);
}
