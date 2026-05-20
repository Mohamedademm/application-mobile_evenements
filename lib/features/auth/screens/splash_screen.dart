import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:event_admin_app/core/theme/app_colors.dart';
import 'package:event_admin_app/features/auth/providers/auth_provider.dart';

/// Écran splash premium avec vérification de session.
class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {


  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: isDark
              ? AppColors.splashGradientDark
              : AppColors.splashGradientLight,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // ── Logo & App Name ───────────────────────────────────────────
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo icon
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.event_note_rounded,
                    size: 52,
                    color: Colors.white,
                  ),
                )
                    .animate(onPlay: (controller) => controller.repeat(reverse: true))
                    .scale(
                      begin: const Offset(0.8, 0.8),
                      end: const Offset(1.0, 1.0),
                      duration: 1.seconds,
                      curve: Curves.easeInOut,
                    )
                    .shimmer(
                      duration: 2.seconds,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),

                const SizedBox(height: 20),

                // App name
                const Text(
                  'Event Admin',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    letterSpacing: -0.5,
                  ),
                ).animate().fadeIn(delay: 300.ms, duration: 600.ms).slideY(
                      begin: 0.3,
                      delay: 300.ms,
                      curve: Curves.easeOutCubic,
                    ),

                const SizedBox(height: 6),

                Text(
                  'Gestion d\'événements',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.white.withValues(alpha: 0.65),
                    letterSpacing: 0.5,
                  ),
                ).animate().fadeIn(delay: 450.ms, duration: 600.ms),

                const SizedBox(height: 60),

                // Loading indicator
                SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: Colors.white.withValues(alpha: 0.6),
                  ),
                ).animate().fadeIn(delay: 800.ms, duration: 400.ms),
              ],
            ),

            // ── Version number (bottom) ────────────────────────────────────
            Positioned(
              bottom: 32,
              child: Text(
                'v1.0.0',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11,
                  color: Colors.white.withValues(alpha: 0.4),
                ),
              ).animate().fadeIn(delay: 1000.ms, duration: 400.ms),
            ),
          ],
        ),
      ),
    );
  }
}
