import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';

class LoginScreen extends HookWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();
    final isLoading = useState(false);
    final errorMessage = useState<String?>(null);
    final authService = AuthService();

    Future<void> handleLogin() async {
      if (emailController.text.isEmpty || passwordController.text.isEmpty) {
        errorMessage.value = 'Please fill in all fields';
        return;
      }

      isLoading.value = true;
      errorMessage.value = null;

      try {
        final response = await authService.signInEmail(
          emailController.text.trim(),
          passwordController.text,
        );

        if (response.user != null) {
          if (context.mounted) {
            context.go('/home');
          }
        }
      } catch (e) {
        errorMessage.value = e.toString();
      } finally {
        isLoading.value = false;
      }
    }

    Future<void> handleGoogleLogin() async {
      isLoading.value = true;
      errorMessage.value = null;

      try {
        final success = await authService.signInWithGoogle();
        if (success) {
          if (context.mounted) {
            context.go('/home');
          }
        } else {
          errorMessage.value = 'Google login failed';
        }
      } catch (e) {
        errorMessage.value = e.toString();
      } finally {
        isLoading.value = false;
      }
    }

    Future<void> handleOtpLogin() async {
      if (emailController.text.isEmpty) {
        errorMessage.value = 'Please enter your email';
        return;
      }

      isLoading.value = true;
      errorMessage.value = null;

      try {
        await authService.sendOtp(emailController.text.trim());
        if (context.mounted) {
          context.go('/verify');
        }
      } catch (e) {
        errorMessage.value = e.toString();
      } finally {
        isLoading.value = false;
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome Back',
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Sign in to continue',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 32),
              InputField(
                controller: emailController,
                label: 'Email',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              InputField(
                controller: passwordController,
                label: 'Password',
                obscureText: true,
              ),
              if (errorMessage.value != null) ...[
                const SizedBox(height: 16),
                Text(
                  errorMessage.value!,
                  style: const TextStyle(color: Colors.red),
                ),
              ],
              const SizedBox(height: 24),
              CustomButton(
                text: 'Continue',
                onPressed: handleLogin,
                isLoading: isLoading.value,
              ),
              const SizedBox(height: 16),
              CustomButton(
                text: 'Continue with Google',
                onPressed: handleGoogleLogin,
                isLoading: isLoading.value,
                backgroundColor: Colors.white,
                textColor: Colors.black,
              ),
              const SizedBox(height: 16),
              CustomButton(
                text: 'Continue with Apple',
                onPressed: () {},
                backgroundColor: Colors.black,
                textColor: Colors.white,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: handleOtpLogin,
                  child: Text(
                    'Forgot password?',
                    style: GoogleFonts.inter(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Don\'t have an account? ',
                    style: GoogleFonts.inter(color: Colors.grey[600]),
                  ),
                  TextButton(
                    onPressed: () => context.go('/signup'),
                    child: Text(
                      'Sign Up',
                      style: GoogleFonts.inter(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
