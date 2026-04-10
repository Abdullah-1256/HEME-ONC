import 'package:get/get.dart';
import '../routes/app_routes.dart';

class QuestionOption {
  final String id;
  final String label;
  final String text;
  bool isSelected;

  QuestionOption({
    required this.id,
    required this.label,
    required this.text,
    this.isSelected = false,
  });
}

class PastQuestionDetail {
  final String id;
  final String date;
  final String category;
  final String title;
  final String fullQuestion;
  final List<QuestionOption> options;
  bool isFavorite;

  PastQuestionDetail({
    required this.id,
    required this.date,
    required this.category,
    required this.title,
    required this.fullQuestion,
    required this.options,
    this.isFavorite = false,
  });
}

class PastQuestionDetailController extends GetxController {
  late PastQuestionDetail question;
  final selectedAnswer = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadQuestion();
  }

  void _loadQuestion() {
    final questionId = Get.arguments as String?;

    question = PastQuestionDetail(
      id: questionId ?? '1',
      date: '03-18-2026',
      category: 'Genitourinary',
      title:
          'A 65-year-old man is diagnosed with very high-risk localized prostate cancer',
      fullQuestion:
          'A 65-year-old man is diagnosed with very high-risk localized prostate cancer (Gleason 5+4=9, PSA 35 ng/mL, clinical stage T3a). He completes definitive external beam radiation therapy with concurrent androgen deprivation therapy (ADT). He tolerates treatment well with an ECOG performance status of 0. Which of the following agents is FDA-approved to be added to ADT following radiation in the very high-risk localized prostate cancer setting?',
      options: [
        QuestionOption(id: 'a', label: 'A', text: 'Darolutamide'),
        QuestionOption(id: 'b', label: 'B', text: 'Apalutamide'),
        QuestionOption(id: 'c', label: 'C', text: 'Abiraterone'),
        QuestionOption(id: 'd', label: 'D', text: 'Enzalutamide'),
      ],
      isFavorite: false,
    );
  }

  void selectAnswer(String optionId) {
    selectedAnswer.value = optionId;
    for (var option in question.options) {
      option.isSelected = option.id == optionId;
    }
  }

  void toggleFavorite() {
    question.isFavorite = !question.isFavorite;
  }

  void goToReport() {
    Get.toNamed(AppRoutes.report);
  }

  void goBack() {
    Get.back();
  }
}
