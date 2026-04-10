import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:heme_onc/profile/edit_profile_controller.dart';
import '../theme/app_colors.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<EditProfileController>();

    return Scaffold(
      backgroundColor: AppColors.whiteContainer,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => controller.goBack(),
        ),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  _getCurrentDate(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                Text(
                  _getCurrentDay(),
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 40),
            const Center(
              child: Text(
                'Edit Profile',
                style: TextStyle(
                  color: AppColors.backgroundPurple,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),
            _buildTextField(
              controller: controller.email,
              icon: Icons.email_outlined,
              hint: 'abdullahmubashar280@gmail.com',
            ),
            _buildTextField(
              controller: controller.firstName,
              icon: Icons.person_outline,
              hint: 'Abdullah',
            ),
            _buildTextField(
              controller: controller.lastName,
              icon: Icons.person_outline,
              hint: 'Mubashar',
            ),
            _buildDropdownField(controller),
            _buildTextField(
              controller: controller.oldPassword,
              icon: Icons.lock_outline,
              hint: 'Old Password',
              isPassword: true,
            ),
            _buildTextField(
              controller: controller.newPassword,
              icon: Icons.lock_outline,
              hint: 'New Password',
              isPassword: true,
            ),
            _buildTextField(
              controller: controller.confirmPassword,
              icon: Icons.lock_outline,
              hint: 'Confirm New Password',
              isPassword: true,
            ),
            const SizedBox(height: 30),
            Obx(
              () => SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: controller.isLoading.value
                      ? null
                      : () => controller.updateProfile(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.darkPurpleButton,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: controller.isLoading.value
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          'Update Profile',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required RxString controller,
    required IconData icon,
    required String hint,
    bool isPassword = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextFormField(
        onChanged: (value) => controller.value = value,
        obscureText: isPassword,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.inputText, fontSize: 15),
          prefixIcon: Icon(icon, color: AppColors.backgroundPurple),
          suffixIcon: isPassword
              ? const Icon(Icons.visibility_outlined, color: Colors.grey)
              : null,
          contentPadding: const EdgeInsets.symmetric(vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.inputBorder),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.inputBorder),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField(EditProfileController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.inputBorder),
          borderRadius: BorderRadius.circular(8),
        ),
        child: DropdownButtonHideUnderline(
          child: Obx(
            () => DropdownButton<String>(
              value: controller.selectedRole.value,
              isExpanded: true,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: AppColors.inputText,
              ),
              items: <String>['Other', 'Admin', 'User'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Row(
                    children: [
                      const Icon(
                        Icons.business_outlined,
                        color: AppColors.backgroundPurple,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        value,
                        style: const TextStyle(color: AppColors.inputText),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                controller.selectedRole.value = newValue!;
              },
            ),
          ),
        ),
      ),
    );
  }

  String _getCurrentDate() {
    final now = DateTime.now();
    return '${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}-${now.year}';
  }

  String _getCurrentDay() {
    final now = DateTime.now();
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    return days[now.weekday - 1];
  }
}
