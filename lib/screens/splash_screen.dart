import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class SplashScreen extends HookWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    useEffect(() {
      Future.delayed(const Duration(seconds: 2), () {
        if (authService.checkSession()) {
          if (context.mounted) {
            context.go('/home');
          }
        } else {
          if (context.mounted) {
            context.go('/login');
          }
        }
      });
      return null;
    }, []);

    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: const Center(
        child: Text(
          'Bravoo',
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
