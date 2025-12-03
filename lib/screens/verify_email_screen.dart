import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/auth_service.dart';
import '../widgets/custom_button.dart';
import '../widgets/input_field.dart';

class VerifyEmailScreen extends HookWidget {
  const VerifyEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final otpController = useTextEditingController();
    final isLoading = useState(false);
    final errorMessage = useState<String?>(null);
    final authService = AuthService();

    Future<void> handleVerify() async {
      if (otpController.text.isEmpty) {
        errorMessage.value = 'Please enter the OTP code';
        return;
      }

      isLoading.value = true;
      errorMessage.value = null;

      try {
        final success = await authService.verifyOtp(otpController.text.trim());
        if (success) {
          if (context.mounted) {
            context.go('/home');
          }
        } else {
          errorMessage.value = 'Invalid OTP code';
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
                'Verify Email',
                style: GoogleFonts.inter(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter the code sent to your email',
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.grey[600],
                ),
              ),
              const SizedBox(height: 32),
              InputField(
                controller: otpController,
                label: 'OTP Code',
                keyboardType: TextInputType.number,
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
                text: 'Verify',
                onPressed: handleVerify,
                isLoading: isLoading.value,
              ),
              const SizedBox(height: 16),
              Center(
                child: TextButton(
                  onPressed: () => context.go('/login'),
                  child: Text(
                    'Back to Login',
                    style: GoogleFonts.inter(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


