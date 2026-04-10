import 'package:get/get.dart';
import 'package:heme_onc/routes/app_routes.dart';

class PastQuestion {
  final String id;
  final String date;
  final String category;
  final String title;
  final String preview;
  bool isFavorite;

  PastQuestion({
    required this.id,
    required this.date,
    required this.category,
    required this.title,
    required this.preview,
    this.isFavorite = false,
  });
}

class PastQuestionsController extends GetxController {
  final questions = <PastQuestion>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadPastQuestions();
  }

  void _loadPastQuestions() {
    isLoading.value = true;

    Future.delayed(const Duration(seconds: 1), () {
      questions.value = [
        PastQuestion(
          id: '1',
          date: '03-19-2026',
          category: 'test',
          title: 'test Question Of The Day',
          preview: 'test Question Of The Day',
          isFavorite: false,
        ),
        PastQuestion(
          id: '2',
          date: '03-28-2026',
          category: 'Genitourinary',
          title:
              'A 65-year-old man is diagnosed with very high-risk localized prostate cancer',
          preview:
              'A 65-year-old man is diagnosed with very high-risk localized prostate cancer (Gleason 5+4=9, PSA 35 ng/mL, clinical stage T3a). He completes definitive ...',
          isFavorite: false,
        ),
        PastQuestion(
          id: '3',
          date: '03-27-2026',
          category: 'Hematology',
          title:
              'A 54-year-old man is newly diagnosed with acute myeloid leukemia',
          preview:
              'A 54-year-old man is newly diagnosed with acute myeloid leukemia (AML) with favorable-risk cytogenetics including t(8;21). His treatment team r...',
          isFavorite: false,
        ),
        PastQuestion(
          id: '4',
          date: '03-26-2026',
          category: 'Gastrointestinal',
          title:
              'A 55-year-old woman is diagnosed with locally advanced rectal adenocarcinoma',
          preview:
              'A 55-year-old woman is diagnosed with locally advanced rectal adenocarcinoma staged T3N0 on MRI. Immunohistochemistry reveals loss of MLH1 ...',
          isFavorite: false,
        ),
        PastQuestion(
          id: '5',
          date: '03-25-2026',
          category: 'Hematology',
          title:
              'A 58-year-old man presents with fatigue and recurrent infections',
          preview:
              'A 58-year-old man presents with fatigue and recurrent infections. Physical examination reveals splenomegaly. CBC shows pancytopenia: WBC 2,10...',
          isFavorite: false,
        ),
        PastQuestion(
          id: '6',
          date: '03-24-2026',
          category: 'Oncology',
          title:
              'A 42-year-old woman with newly diagnosed stage IIIB breast cancer',
          preview:
              'A 42-year-old woman with newly diagnosed stage IIIB breast cancer presents for treatment planning...',
          isFavorite: false,
        ),
      ];
      isLoading.value = false;
    });
  }

  void toggleFavorite(String questionId) {
    final index = questions.indexWhere((q) => q.id == questionId);
    if (index != -1) {
      questions[index].isFavorite = !questions[index].isFavorite;
      questions.refresh();
    }
  }

  void selectQuestion(String questionId) {
    Get.toNamed(AppRoutes.pastQuestionDetail, arguments: questionId);
  }
}
