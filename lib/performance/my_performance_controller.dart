import 'package:get/get.dart';

class MyPerformanceController extends GetxController {
  final overallScore = 100.0.obs;
  final totalCorrect = 1.obs;
  final totalQuestions = 1.obs;
  final categoryScores = <CategoryScore>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPerformanceData();
  }

  void _loadPerformanceData() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      totalCorrect.value = 1;
      totalQuestions.value = 1;
      overallScore.value = 100.0;

      categoryScores.value = [
        CategoryScore(
          category: 'Genitourinary',
          percentage: 100.0,
          correct: 1,
          total: 1,
        ),
      ];

      isLoading.value = false;
    });
  }

  void goBack() {
    Get.back();
  }
}

class CategoryScore {
  final String category;
  final double percentage;
  final int correct;
  final int total;

  CategoryScore({
    required this.category,
    required this.percentage,
    required this.correct,
    required this.total,
  });
}
