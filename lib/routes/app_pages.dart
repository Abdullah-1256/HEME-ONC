import 'package:get/get.dart';
import '../auth/login.dart';
import '../auth/register_screen.dart';
import '../home/home_screen.dart';
import '../splash/splash_screen.dart';
import '../auth/login_controller.dart';
import '../auth/register_controller.dart';
import '../home/home_controller.dart';
import '../splash/splash_controller.dart';
import '../questions/question_of_the_day_screen.dart';
import '../questions/question_of_the_day_controller.dart';
import '../questions/past_questions_screen.dart';
import '../questions/past_questions_controller.dart';
import '../questions/past_question_detail_screen.dart';
import '../questions/past_question_detail_controller.dart';
import '../questions/favorites_screen.dart';
import '../questions/favorites_controller.dart';
import '../reports/report_screen.dart';
import '../reports/report_controller.dart';
import '../performance/my_performance_screen.dart';
import '../performance/my_performance_controller.dart';
import '../profile/edit_profile_screen.dart';
import '../profile/edit_profile_controller.dart';
import '../profile/about_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginScreen(),
      binding: LoginBinding(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterScreen(),
      binding: RegisterBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.questionOfTheDay,
      page: () => const QuestionOfTheDayScreen(),
      binding: QuestionOfTheDayBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.report,
      page: () => const ReportScreen(),
      binding: ReportBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.pastQuestions,
      page: () => const PastQuestionsScreen(),
      binding: PastQuestionsBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.pastQuestionDetail,
      page: () => const PastQuestionDetailScreen(),
      binding: PastQuestionDetailBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.favoriteQuestions,
      page: () => const FavoritesScreen(),
      binding: FavoritesBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.myPerformance,
      page: () => const MyPerformanceScreen(),
      binding: MyPerformanceBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.editProfile,
      page: () => const EditProfileScreen(),
      binding: EditProfileBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
    GetPage(
      name: AppRoutes.aboutUs,
      page: () => const AboutScreen(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),
  ];
}

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SplashController>(() => SplashController());
  }
}

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(() => LoginController());
  }
}

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(() => RegisterController());
  }
}

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}

class QuestionOfTheDayBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuestionOfTheDayController>(() => QuestionOfTheDayController());
  }
}

class ReportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ReportController>(() => ReportController());
  }
}

class PastQuestionsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PastQuestionsController>(() => PastQuestionsController());
  }
}

class PastQuestionDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PastQuestionDetailController>(
      () => PastQuestionDetailController(),
    );
  }
}

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoritesController>(() => FavoritesController());
  }
}

class MyPerformanceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MyPerformanceController>(() => MyPerformanceController());
  }
}

class EditProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EditProfileController>(() => EditProfileController());
  }
}
