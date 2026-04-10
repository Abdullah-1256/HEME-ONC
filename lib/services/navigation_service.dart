import 'package:get/get.dart';

class NavigationService extends GetxService {
  Future<void> goToSplash() async {
    await Get.offAllNamed('/splash');
  }

  Future<void> goToLogin() async {
    await Get.offNamed('/login');
  }

  Future<void> goToHome() async {
    await Get.offAllNamed('/home');
  }

  Future<void> goBack() async {
    Get.back();
  }

  Future<void> closeDrawer() async {
    Get.back();
  }
}
