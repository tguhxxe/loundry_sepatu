import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/user_model.dart';
import '../../shared/services/auth_service.dart';
import '../../data/repositories/user_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();

  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final currentUser = Rx<UserModel?>(null);

  @override
  void onInit() {
    super.onInit();
    _checkCurrentUser();
    _listenAuthChanges();
  }

  void _checkCurrentUser() {
    final user = AuthService.getCurrentUser();
    if (user != null) {
      _fetchUserProfile(user.id);
    }
  }

  void _listenAuthChanges() {
    AuthService.authStateChanges().listen((state) {
      if (state.event == AuthChangeEvent.signedIn) {
        _checkCurrentUser();
      } else if (state.event == AuthChangeEvent.signedOut) {
        currentUser.value = null;
      }
    });
  }

  Future<void> _fetchUserProfile(String userId) async {
    final user = await UserRepository.fetchUserById(userId);
    currentUser.value = user;
  }

  Future<void> signUp({
    required String email,
    required String password,
    required String fullName,
  }) async {
    if (email.isEmpty || password.isEmpty || fullName.isEmpty) {
      errorMessage.value = 'Semua field harus diisi';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await AuthService.signUp(
        email: email,
        password: password,
        fullName: fullName,
      );

      // If signUp succeeded and returned a user, create profile and go home.
      if (response.user != null) {
        // Create user profile in database
        final newUser = UserModel(
          id: response.user!.id,
          email: email,
          fullName: fullName,
        );
        await UserRepository.upsertUser(newUser);
        currentUser.value = newUser;

        Get.offNamed('/home');
      } else {
        // No user returned: surface a helpful error message (may require email confirmation)
        errorMessage.value =
            'Registrasi berhasil dikirim. Periksa email Anda untuk konfirmasi sebelum login.';
      }
    } catch (e) {
      errorMessage.value = 'Sign up gagal: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      errorMessage.value = 'Email dan password harus diisi';
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    try {
      final response = await AuthService.signIn(
        email: email,
        password: password,
      );

      if (response.user != null) {
        await _fetchUserProfile(response.user!.id);
        Get.offNamed('/home');
      } else {
        // If no user was returned, show helpful guidance.
        errorMessage.value =
            'Login gagal. Pastikan email telah dikonfirmasi dan kredensial benar.';
      }
    } catch (e) {
      errorMessage.value = 'Sign in gagal: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    isLoading.value = true;
    try {
      await AuthService.signOut();
      currentUser.value = null;
      emailController.clear();
      passwordController.clear();
      nameController.clear();
      Get.offNamed('/login');
    } catch (e) {
      errorMessage.value = 'Sign out gagal: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
