import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ReportController extends GetxController {
  final reportController = TextEditingController();
  final isSubmitting = false.obs;

  @override
  void onClose() {
    reportController.dispose();
    super.onClose();
  }

  void submitReport() {
    if (reportController.text.isEmpty) {
      Get.snackbar(
        'Error',
        'Please write something before submitting',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isSubmitting.value = true;

    Future.delayed(const Duration(seconds: 2), () {
      isSubmitting.value = false;
      Get.back();
      Get.snackbar(
        'Success',
        'Your report has been submitted successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
      reportController.clear();
    });
  }

  void cancelReport() {
    reportController.clear();
    Get.back();
  }
}
