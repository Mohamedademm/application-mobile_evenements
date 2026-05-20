import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/attendance/screens/attendance_screen.dart';
import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/events/screens/event_detail_screen.dart';
import '../../features/events/screens/events_list_screen.dart';
import '../../features/events/screens/create_event_screen.dart';
import '../../features/notifications/screens/notifications_screen.dart';
import '../../features/participants/screens/participants_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/profile/screens/edit_profile_screen.dart';
import '../../features/profile/screens/settings_screen.dart';
import '../../shared/widgets/navigation/main_shell.dart';
import '../../features/auth/providers/auth_provider.dart';

part 'app_router.g.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String events = '/events';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
}

@riverpod
GoRouter router(Ref ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull ?? false;
      final isGoingToLogin = state.matchedLocation == AppRoutes.login;
      final isGoingToSplash = state.matchedLocation == AppRoutes.splash;
      
      // En cours de chargement / vérification de session
      if (authState.isLoading) {
        return null;
      }

      if (!isLoggedIn) {
        // Rediriger vers login si on n'est pas déjà dessus
        if (!isGoingToLogin) {
          return AppRoutes.login;
        }
        return null;
      }
      
      // Connecté et sur la page splash ou login
      if (isLoggedIn && (isGoingToLogin || isGoingToSplash)) {
        return AppRoutes.dashboard;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => _fadePage(
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => _fadePage(
          state: state,
          child: const LoginScreen(),
        ),
      ),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(
            path: AppRoutes.dashboard,
            pageBuilder: (context, state) => _fadePage(
              state: state,
              child: const DashboardScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.events,
            pageBuilder: (context, state) => _fadePage(
              state: state,
              child: const EventsListScreen(),
            ),
            routes: [
              GoRoute(
                path: 'create',
                pageBuilder: (context, state) => _fadePage(
                  state: state,
                  child: const CreateEventScreen(),
                ),
              ),
              GoRoute(
                path: ':id',
                pageBuilder: (context, state) => _fadePage(
                  state: state,
                  child: EventDetailScreen(
                    eventId: state.pathParameters['id'] ?? 'event-1',
                  ),
                ),
                routes: [
                  GoRoute(
                    path: 'participants',
                    pageBuilder: (context, state) => _fadePage(
                      state: state,
                      child: ParticipantsScreen(
                        eventId: state.pathParameters['id'] ?? 'event-1',
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'attendance',
                    pageBuilder: (context, state) => _fadePage(
                      state: state,
                      child: AttendanceScreen(
                        eventId: state.pathParameters['id'] ?? 'event-1',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: AppRoutes.notifications,
            pageBuilder: (context, state) => _fadePage(
              state: state,
              child: const NotificationsScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.profile,
            pageBuilder: (context, state) => _fadePage(
              state: state,
              child: const ProfileScreen(),
            ),
            routes: [
              GoRoute(
                path: 'settings',
                pageBuilder: (context, state) => _fadePage(
                  state: state,
                  child: const SettingsScreen(),
                ),
              ),
              GoRoute(
                path: 'edit',
                pageBuilder: (context, state) => _fadePage(
                  state: state,
                  child: const EditProfileScreen(),
                ),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 56),
              const SizedBox(height: 16),
              Text(
                'Page introuvable',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                state.uri.toString(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () => context.go(AppRoutes.dashboard),
                child: const Text('Retour au dashboard'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

CustomTransitionPage<void> _fadePage({
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: const Duration(milliseconds: 220),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: CurveTween(curve: Curves.easeOutCubic).animate(animation),
        child: child,
      );
    },
  );
}
