import 'package:go_router/go_router.dart';
import 'package:sehat_client/src/ui/auth/onboarding/register/account/account_screen.dart';
import 'package:sehat_client/src/ui/auth/onboarding/register/register_screen.dart';
import 'package:sehat_client/src/ui/auth/onboarding/verification/verification_screen.dart';
import 'package:sehat_client/src/ui/auth/splash/splash_screen.dart';
import 'package:sehat_client/src/ui/auth/onboarding/onboarding_screen.dart';
import 'package:sehat_client/src/ui/main/home/home_screen.dart';
import 'package:sehat_client/src/ui/main/main_screen.dart';
import 'package:sehat_client/src/ui/main/services/detail/dr_detail/dr_detail_screen.dart';
import 'package:sehat_client/src/ui/main/services/detail/services_detail.dart';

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
      GoRoute(
        path: '/verification',
        name: 'verification',
        builder: (context, state) => VerificationScreen(),
      ),
      GoRoute(
        path: '/account',
        name: 'account',
        builder: (context, state) => AccountScreen(),
      ),
      GoRoute(
        path: '/main',
        name: 'main',
        builder: (context, state) => MainScreen(),
      ),
      GoRoute(
        path: '/home',
        name: 'home',
        builder: (context, state) => HomeScreen(),
      ),
      GoRoute(
        path: '/services_detail',
        name: 'services_detail',
        builder: (context, state) => ServicesDetail(),
      ),
      GoRoute(
        path: '/dr_detail_screen',
        name: 'dr_detail_screen',
        builder: (context, state) => DrDetailScreen(),
      ),
    ],
  );
}