import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  static Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await Supabase.instance.client.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
    return response;
  }

  static Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return await Supabase.instance.client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  static Future<void> signOut() async {
    await Supabase.instance.client.auth.signOut();
  }

  static User? getCurrentUser() {
    return Supabase.instance.client.auth.currentUser;
  }

  static bool isLoggedIn() {
    return Supabase.instance.client.auth.currentSession != null;
  }

  static Stream<AuthState> authStateChanges() {
    return Supabase.instance.client.auth.onAuthStateChange;
  }
}
