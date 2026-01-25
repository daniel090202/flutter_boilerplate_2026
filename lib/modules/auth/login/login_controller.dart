import 'package:get/get.dart';
import 'package:flutter/material.dart';

import 'login_state.dart';

import '../../../../services/auth_service.dart';

class LoginController extends GetxController {
  final LoginState state = LoginState();
  final AuthService _authService = Get.find<AuthService>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void login() async {
    state.isLoading.value = true;

    try {
      await _authService.login(emailController.text, passwordController.text);
    } catch (e) {
      // Handle error if needed, AuthService already shows snackbar
    } finally {
      state.isLoading.value = false;
    }
  }

  void togglePasswordVisibility() {
    state.isPasswordVisible.value = !state.isPasswordVisible.value;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    
    super.onClose();
  }
}
