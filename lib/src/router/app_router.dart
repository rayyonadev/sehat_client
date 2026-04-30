import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/ui/auth/onboarding/register/register_screen.dart';
import 'package:sehat_client/src/ui/auth/splash/splash_screen.dart';
import 'package:sehat_client/src/ui/auth/onboarding/onboarding_screen.dart';

class AppRouter {
  static final GoRouter appRouter = GoRouter(
    initialLocation: '/',

    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => RegisterScreen(),
      ),
    ],
  );
}