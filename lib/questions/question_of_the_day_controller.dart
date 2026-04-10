import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../routes/app_routes.dart';

class QuestionOption {
  final String id;
  final String label;
  final String text;
  final bool isCorrect;
  bool isSelected = false;

  QuestionOption({
    required this.id,
    required this.label,
    required this.text,
    required this.isCorrect,
  });
}

class Question {
  final String id;
  final String date;
  final String category;
  final String title;
  final List<QuestionOption> options;
  final String explanation;
  final String reference;
  final String? videoUrl;
  bool isFavorite;

  Question({
    required this.id,
    required this.date,
    required this.category,
    required this.title,
    required this.options,
    required this.explanation,
    required this.reference,
    this.videoUrl,
    this.isFavorite = false,
  });
}

class QuestionOfTheDayController extends GetxController {
  late Question currentQuestion;
  late VideoPlayerController? videoController;

  final isAnswerSubmitted = false.obs;
  final selectedAnswer = ''.obs;
  final isFavorite = false.obs;
  final isVideoInitialized = false.obs;
  final isVideoPlaying = false.obs;

  @override
  void onInit() {
    super.onInit();
    _loadQuestion();
  }

  void _loadQuestion() {
    currentQuestion = Question(
      id: '1',
      date: DateTime.now().toString().split(' ')[0],
      category: 'Genitourinary',
      title: 'test Q1',
      options: [
        QuestionOption(id: 'a', label: 'A', text: 'a', isCorrect: true),
        QuestionOption(id: 'b', label: 'B', text: 'b', isCorrect: false),
        QuestionOption(id: 'c', label: 'C', text: 'c', isCorrect: false),
        QuestionOption(id: 'd', label: 'D', text: 'd', isCorrect: false),
      ],
      explanation: 'test .....',
      reference: 'https://oncbrothers.com/',
      videoUrl: null,
    );
    isFavorite.value = currentQuestion.isFavorite;
    _initializeVideo();
  }

  void _initializeVideo() {
    if (currentQuestion.videoUrl != null &&
        currentQuestion.videoUrl!.isNotEmpty) {
      videoController = VideoPlayerController.network(currentQuestion.videoUrl!)
        ..initialize()
            .then((_) {
              isVideoInitialized.value = true;
            })
            .catchError((error) {
              Get.snackbar(
                'Video Error',
                'Failed to load video',
                snackPosition: SnackPosition.BOTTOM,
              );
            });
    }
  }

  void selectAnswer(String optionId) {
    if (!isAnswerSubmitted.value) {
      selectedAnswer.value = optionId;
      currentQuestion.options
              .firstWhere((option) => option.id == optionId)
              .isSelected =
          true;
    }
  }

  void submitAnswer() {
    if (selectedAnswer.isEmpty) {
      Get.snackbar(
        'Please Select',
        'Select an answer before submitting',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    isAnswerSubmitted.value = true;
  }

  void toggleFavorite() {
    isFavorite.value = !isFavorite.value;
    currentQuestion.isFavorite = isFavorite.value;
  }

  void toggleVideoPlayPause() {
    if (videoController != null && isVideoInitialized.value) {
      if (isVideoPlaying.value) {
        videoController!.pause();
      } else {
        videoController!.play();
      }
      isVideoPlaying.value = !isVideoPlaying.value;
    }
  }

  void showReport() {
    Get.toNamed(AppRoutes.report);
  }

  @override
  void onClose() {
    videoController?.dispose();
    super.onClose();
  }
}
