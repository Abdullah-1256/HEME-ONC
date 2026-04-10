import 'package:get/get.dart';
import 'package:heme_onc/routes/app_routes.dart';

class FavoritesController extends GetxController {
  final favoriteQuestions = <FavoriteQuestion>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadFavoriteQuestions();
  }

  void _loadFavoriteQuestions() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      favoriteQuestions.value = [
        FavoriteQuestion(
          id: '2',
          date: '03-28-2026',
          category: 'Genitourinary',
          title:
              'A 65-year-old man is diagnosed with very high-risk localized prostate cancer',
          preview:
              'A 65-year-old man is diagnosed with very high-risk localized prostate cancer (Gleason 5+4=9, PSA 35 ng/mL, clinical stage T3a). He completes definitive ...',
          isFavorite: true,
        ),
      ];
      isLoading.value = false;
    });
  }

  void toggleFavorite(String questionId) {
    final index = favoriteQuestions.indexWhere((q) => q.id == questionId);
    if (index != -1) {
      favoriteQuestions.removeAt(index);
      favoriteQuestions.refresh();
    }
  }

  void selectQuestion(String questionId) {
    Get.toNamed(AppRoutes.pastQuestionDetail, arguments: questionId);
  }
}

class FavoriteQuestion {
  final String id;
  final String date;
  final String category;
  final String title;
  final String preview;
  bool isFavorite;

  FavoriteQuestion({
    required this.id,
    required this.date,
    required this.category,
    required this.title,
    required this.preview,
    this.isFavorite = true,
  });
}
