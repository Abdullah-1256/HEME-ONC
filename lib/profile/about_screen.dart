import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heme_onc/theme/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteContainer,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'About Us',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: const Center(
        child: Text(
          'This is test screen',
          style: TextStyle(fontSize: 18, color: AppColors.blackText),
        ),
      ),
    );
  }
}
