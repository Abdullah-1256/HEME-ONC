import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../theme/app_colors.dart';
import 'login_controller.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginController controller = Get.find<LoginController>();
    final screenSize = MediaQuery.of(context).size;
    final statusBarHeight = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.backgroundPurple,
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: statusBarHeight),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20.0, 60.0, 20.0, 40.0),
              alignment: Alignment.centerLeft,
              child: const Text(
                'Login',
                style: TextStyle(
                  color: AppColors.whiteText,
                  fontSize: 48.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            Container(
              width: double.infinity,
              constraints: BoxConstraints(
                minHeight: screenSize.height - statusBarHeight - 160,
              ),
              decoration: const BoxDecoration(
                color: AppColors.whiteContainer,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(60.0),
                  topRight: Radius.circular(60.0),
                ),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 25.0,
                vertical: 40.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: controller.emailController,
                    decoration: InputDecoration(
                      hintText: 'Enter Your Email Address',
                      hintStyle: const TextStyle(
                        color: AppColors.inputText,
                        fontSize: 16.0,
                      ),
                      prefixIcon: const Icon(
                        Icons.email_outlined,
                        color: AppColors.darkPurpleButton,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: Colors.black,
                          width: 1,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                        borderSide: const BorderSide(
                          color: Colors.black,
                          width: 1,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20.0),

                  Obx(
                    () => TextFormField(
                      controller: controller.passwordController,
                      obscureText: controller.obscurePassword.value,
                      decoration: InputDecoration(
                        hintText: 'Enter Password',
                        hintStyle: const TextStyle(
                          color: AppColors.inputText,
                          fontSize: 16.0,
                        ),
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: AppColors.darkPurpleButton,
                        ),
                        suffixIcon: IconButton(
                          icon: Icon(
                            controller.obscurePassword.value
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            color: AppColors.inputText,
                          ),
                          onPressed: controller.toggleObscurePassword,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.black,
                            width: 1,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          borderSide: const BorderSide(
                            color: Colors.black,
                            width: 1,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15.0),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Obx(
                            () => GestureDetector(
                              onTap: controller.toggleAllowLoginWithDevice,
                              child: Container(
                                height: 20.0,
                                width: 20.0,
                                decoration: BoxDecoration(
                                  color: controller.allowLoginWithDevice.value
                                      ? AppColors.backgroundPurple
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: AppColors.backgroundPurple,
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(4.0),
                                ),
                                child: controller.allowLoginWithDevice.value
                                    ? const Icon(
                                        Icons.check,
                                        color: AppColors.whiteText,
                                        size: 16.0,
                                      )
                                    : null,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          const Text(
                            'Allow login with device',
                            style: TextStyle(
                              color: AppColors.blackText,
                              fontSize: 14.0,
                            ),
                          ),
                        ],
                      ),
                      TextButton(
                        onPressed: controller.forgotPassword,
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(
                            color: AppColors.accentBlueText,
                            fontSize: 14.0,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30.0),

                  ElevatedButton(
                    onPressed: controller.login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkPurpleButton,
                      padding: const EdgeInsets.symmetric(vertical: 15.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: AppColors.whiteText,
                        fontSize: 22.0,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30.0),

                  Center(
                    child: TextButton(
                      onPressed: controller.navigateToRegistration,
                      child: const Text(
                        "Don't have an Account? Create One",
                        style: TextStyle(
                          color: AppColors.accentBlueText,
                          fontSize: 14.0,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
