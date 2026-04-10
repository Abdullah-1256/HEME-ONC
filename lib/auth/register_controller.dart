import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heme_onc/routes/app_routes.dart';

class RegisterController extends GetxController {
  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final selectedProfession = ''.obs;
  final isPasswordVisible = false.obs;
  final isConfirmPasswordVisible = false.obs;
  final isLoading = false.obs;

  final professions = [
    'Select Profession',
    'Doctor',
    'Nurse',
    'Pharmacist',
    'Medical Student',
    'Resident',
    'Fellow',
    'Other',
  ];

  @override
  void onInit() {
    super.onInit();
    selectedProfession.value = professions[0];
  }

  bool validateForm() {
    if (firstNameController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter first name',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (lastNameController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter last name',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (emailController.text.isEmpty || !_isValidEmail(emailController.text)) {
      Get.snackbar(
        'Error',
        'Please enter valid email address',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (selectedProfession.value == professions[0]) {
      Get.snackbar(
        'Error',
        'Please select a profession',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (passwordController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter password',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (passwordController.text.length < 6) {
      Get.snackbar(
        'Error',
        'Password must be at least 6 characters',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    if (passwordController.text != confirmPasswordController.text) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    }
    return true;
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    return emailRegex.hasMatch(email);
  }

  Future<void> register() async {
    if (!validateForm()) return;

    isLoading.value = true;

    try {
      await Future.delayed(const Duration(seconds: 2));

      Get.snackbar(
        'Success',
        'Account created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      firstNameController.clear();
      lastNameController.clear();
      emailController.clear();
      passwordController.clear();
      confirmPasswordController.clear();
      selectedProfession.value = professions[0];

      Get.offNamed(AppRoutes.login);
    } catch (e) {
      Get.snackbar(
        'Error',
        'Registration failed. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void goToLogin() {
    Get.toNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    firstNameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
