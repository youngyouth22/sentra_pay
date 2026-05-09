import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import 'package:sentra_pay/common/app_routes.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/auth/presentation/pages/auth_page.dart';
import '../local_storage/local_storage_service.dart';
import 'auth_status_notifier.dart';

class AppRouter {
  static AuthStatusNotifier get authStatusNotifier => GetIt.instance<AuthStatusNotifier>();

  static final router = GoRouter(
    initialLocation: AppRoutes.root,
    refreshListenable: authStatusNotifier,
    redirect: (BuildContext context, GoRouterState state) {
      final localStorageService = GetIt.instance<LocalStorageService>();
      final hasSeenOnboarding = localStorageService.hasSeenOnboarding();
      final isGoingToOnboarding = state.matchedLocation == '/onboarding';

      if (!hasSeenOnboarding && !isGoingToOnboarding) {
        return AppRoutes.onboarding;
      }

      if (hasSeenOnboarding && isGoingToOnboarding) {
        return AppRoutes
            .root; // If they try to go back to onboarding but have already seen it, send to home (or login)
      }

      final authStatus = authStatusNotifier.status;
      final isGoingToLogin = state.matchedLocation == AppRoutes.login;

      if (hasSeenOnboarding) {
        // If not authenticated (this includes unknown and unauthenticated), redirect to login
        if (authStatus != AuthStatus.authenticated && !isGoingToLogin) {
          return AppRoutes.login;
        }

        if (authStatus == AuthStatus.authenticated && isGoingToLogin) {
          return AppRoutes.root;
        }
      }

      return null; // No redirection needed
    },
    routes: [
      GoRoute(
        path: AppRoutes.root,
        name: 'home',
        builder: (context, state) => HomePage(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => AuthPage(),
      ),
    ],
  );
}
