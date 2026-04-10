import 'package:get/get.dart';

class EditProfileController extends GetxController {
  final selectedRole = 'Other'.obs;
  final isLoading = false.obs;
  final email = ''.obs;
  final firstName = ''.obs;
  final lastName = ''.obs;
  final oldPassword = ''.obs;
  final newPassword = ''.obs;
  final confirmPassword = ''.obs;

  void goBack() {
    Get.back();
  }

  void updateProfile() {
    if (email.value.isEmpty ||
        firstName.value.isEmpty ||
        lastName.value.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill in all required fields',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (newPassword.value.isNotEmpty &&
        newPassword.value != confirmPassword.value) {
      Get.snackbar(
        'Error',
        'Passwords do not match',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      isLoading.value = false;
      Get.snackbar(
        'Success',
        'Profile updated successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      Get.back();
    });
  }
}
