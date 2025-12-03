import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Sign up with email and password
  Future<AuthResponse> signUp(String email, String password) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
    );
  }

  // Sign in with email and password
  Future<AuthResponse> signInEmail(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Sign in with Google OAuth
  Future<bool> signInWithGoogle() async {
    try {
      await _supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: 'http://localhost:3000', // For web
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  // Send OTP for email verification
  Future<void> sendOtp(String email) async {
    await _supabase.auth.signInWithOtp(
      email: email,
    );
  }

  // Verify OTP code
  Future<bool> verifyOtp(String token) async {
    try {
      final response = await _supabase.auth.verifyOTP(
        type: OtpType.email,
        token: token,
      );
      return response.user != null;
    } catch (e) {
      return false;
    }
  }

  // Check if user session exists
  bool checkSession() {
    return _supabase.auth.currentUser != null;
  }

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;

  // Listen to auth state changes
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;
}
