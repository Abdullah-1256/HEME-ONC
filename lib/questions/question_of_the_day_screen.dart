import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';
import '../theme/app_colors.dart';
import 'question_of_the_day_controller.dart';

class QuestionOfTheDayScreen extends StatelessWidget {
  const QuestionOfTheDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final QuestionOfTheDayController controller =
        Get.find<QuestionOfTheDayController>();

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundPurple,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          'Question of the Day',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0, top: 8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  controller.currentQuestion.date,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _getDayName(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildQuestionCard(controller),
              const SizedBox(height: 24),

              _buildOptionsSection(controller),
              const SizedBox(height: 24),

              if (controller.currentQuestion.videoUrl != null &&
                  controller.currentQuestion.videoUrl!.isNotEmpty)
                _buildVideoPlayer(controller),

              const SizedBox(height: 24),

              _buildExplanationSection(controller),
              const SizedBox(height: 24),

              _buildReferenceSection(controller),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomBar(controller),
    );
  }

  Widget _buildQuestionCard(QuestionOfTheDayController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.currentQuestion.date,
                style: const TextStyle(
                  color: Color(0xFFC084BC),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Obx(
                () => GestureDetector(
                  onTap: controller.toggleFavorite,
                  child: Icon(
                    controller.isFavorite.value
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: Colors.red,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            controller.currentQuestion.category,
            style: const TextStyle(
              color: Color(0xFF2C3E50),
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            controller.currentQuestion.title,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionsSection(QuestionOfTheDayController controller) {
    return Column(
      children: controller.currentQuestion.options
          .map((option) => _buildOptionTile(controller, option))
          .toList(),
    );
  }

  Widget _buildOptionTile(
    QuestionOfTheDayController controller,
    QuestionOption option,
  ) {
    return Obx(() {
      bool isSelected = controller.selectedAnswer.value == option.id;
      bool isCorrect = option.isCorrect;
      bool isAnswerSubmitted = controller.isAnswerSubmitted.value;

      Color backgroundColor = Colors.grey.shade100;
      Color borderColor = Colors.transparent;
      Color textColor = Colors.black;

      if (isAnswerSubmitted) {
        if (isSelected && isCorrect) {
          backgroundColor = const Color(0xFFD4EDDA);
          borderColor = const Color(0xFF28A745);
        } else if (isSelected && !isCorrect) {
          backgroundColor = const Color(0xFFF8D7DA);
          borderColor = const Color(0xFFDC3545);
        } else if (!isSelected && isCorrect) {
          backgroundColor = const Color(0xFFD4EDDA);
          borderColor = const Color(0xFF28A745);
        }
      } else if (isSelected) {
        backgroundColor = const Color(0xFFD4EDDA);
        borderColor = const Color(0xFF28A745);
      }

      return GestureDetector(
        onTap: () => controller.selectAnswer(option.id),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(color: borderColor, width: 1.5),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isSelected && isAnswerSubmitted
                      ? (isCorrect ? const Color(0xFF28A745) : Colors.red)
                      : Colors.grey,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    option.label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  option.text,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              if (isAnswerSubmitted && isSelected && isCorrect)
                const Icon(
                  Icons.check_circle,
                  color: Color(0xFF28A745),
                  size: 24,
                )
              else if (isAnswerSubmitted && isSelected && !isCorrect)
                const Icon(Icons.cancel, color: Colors.red, size: 24),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildVideoPlayer(QuestionOfTheDayController controller) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.black,
      ),
      child: Obx(() {
        if (!controller.isVideoInitialized.value) {
          return Container(
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade300,
            ),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        return Stack(
          alignment: Alignment.center,
          children: [
            AspectRatio(
              aspectRatio: controller.videoController!.value.aspectRatio,
              child: VideoPlayer(controller.videoController!),
            ),
            if (!controller.isVideoPlaying.value)
              GestureDetector(
                onTap: controller.toggleVideoPlayPause,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  padding: const EdgeInsets.all(16),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 48,
                  ),
                ),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildExplanationSection(QuestionOfTheDayController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Explanation',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Icon(Icons.expand_less, color: Colors.grey.shade600),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          controller.currentQuestion.explanation,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildReferenceSection(QuestionOfTheDayController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Reference:',
          style: TextStyle(
            color: Colors.black,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {
            Get.snackbar(
              'Reference',
              'Opening: ${controller.currentQuestion.reference}',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
          child: Text(
            controller.currentQuestion.reference,
            style: const TextStyle(
              color: Colors.blue,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBottomBar(QuestionOfTheDayController controller) {
    return Obx(
      () => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (!controller.isAnswerSubmitted.value)
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.submitAnswer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.backgroundPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Submit Answer',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
            else
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: controller.showReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.backgroundPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Report',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  String _getDayName() {
    final days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final dayIndex = DateTime.now().weekday - 1;
    return days[dayIndex];
  }
}
