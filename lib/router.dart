import 'package:go_router/go_router.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/verify_email_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';

final authService = AuthService();

final router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/verify',
      builder: (context, state) => const VerifyEmailScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
  ],
  redirect: (context, state) {
    final isLoggedIn = authService.checkSession();
    final isGoingToLogin = state.matchedLocation == '/login';
    final isGoingToSignup = state.matchedLocation == '/signup';
    final isGoingToSplash = state.matchedLocation == '/';
    final isGoingToVerify = state.matchedLocation == '/verify';

    // If user is logged in and trying to access auth pages, redirect to home
    if (isLoggedIn && (isGoingToLogin || isGoingToSignup)) {
      return '/home';
    }

    // If user is not logged in and trying to access protected pages, redirect to login
    if (!isLoggedIn && !isGoingToLogin && !isGoingToSignup && !isGoingToSplash && !isGoingToVerify) {
      return '/login';
    }

    return null;
  },
);
