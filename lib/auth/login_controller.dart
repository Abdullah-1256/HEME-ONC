import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final allowLoginWithDevice = true.obs;
  final obscurePassword = true.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  void toggleObscurePassword() {
    obscurePassword.value = !obscurePassword.value;
  }

  void toggleAllowLoginWithDevice() {
    allowLoginWithDevice.value = !allowLoginWithDevice.value;
  }

  void login() {
    Get.offNamed(AppRoutes.home);
  }

  void forgotPassword() {
    Get.snackbar(
      'Forgot Password',
      'Feature coming soon',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void navigateToRegistration() {
    Get.toNamed(AppRoutes.register);
  }
}
