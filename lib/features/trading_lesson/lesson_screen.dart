import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/lesson_provider.dart';
import 'models/trading_lesson_models.dart';
import '../../core/startup/startup_service.dart';
import 'widgets/animated_progress_bar.dart';
import 'widgets/finley_guide.dart';
import 'widgets/quiz_option_card.dart';
import 'widgets/success_dialog.dart';
import 'package:google_fonts/google_fonts.dart';

class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncValue = ref.watch(lessonProvider);
    final notifier = ref.read(lessonProvider.notifier);

    return asyncValue.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFF10B981))),
      ),
      error: (err, stack) => Scaffold(body: Center(child: Text("Error: $err"))),
      data: (state) => Scaffold(
        backgroundColor: const Color(0xFFF9FAFB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close, color: Colors.grey),
            onPressed: () => notifier.reset(),
          ),
          title: AnimatedProgressBar(
            progress: state.progress,
            color: const Color(0xFF10B981), // Emerald Green
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.bolt, color: Colors.orange, size: 20),
                  Text(
                    "${state.xp} XP",
                    style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ],
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Lesson Content
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getStepTitle(state.currentStep),
                          style: GoogleFonts.outfit(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF1F2937),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          _getStepDescription(state.currentStep),
                          style: const TextStyle(
                            fontSize: 16,
                            color: Color(0xFF4B5563),
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 32),

                        // AI Guide
                        FinleyGuide(
                          message: state.quizStatus == QuizStatus.incorrect
                              ? "Not quite! Remember, high volume means more traders are agreeing with the move."
                              : _getFinleyTip(state.currentStep),
                        ),

                        const SizedBox(height: 40),

                        // Mock Interaction (Visual representation of a candle)
                        if (state.currentStep == 1) _buildHammerVisual(),

                        // Quiz Section
                        if (state.currentStep == 2) _buildQuizSection(state, notifier),
                      ],
                    ),
                  ),
                ),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _canContinue(state)
                        ? (state.isCompleted
                              ? () => showDialog(
                                  context: context,
                                  barrierDismissible: false,
                                  builder: (context) => LessonSuccessDialog(
                                    totalXp: state.xp,
                                    onRestart: () => notifier.reset(),
                                  ),
                                )
                              : () => notifier.nextStep())
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 0,
                    ),
                    child: Text(
                      state.isCompleted ? "FINISH LESSON" : "CONTINUE",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHammerVisual() {
    return Center(
      child: Container(
        width: 100,
        height: 200,
        decoration: BoxDecoration(color: Colors.red[400], borderRadius: BorderRadius.circular(4)),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(width: 4, height: 240, color: Colors.red[400]),
            Container(
              width: 60,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.red[400],
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizSection(LessonState state, LessonProvider notifier) {
    final options = [
      "Low volume is better for confirmation",
      "Volume doesn't matter for Hammer patterns",
      "High volume confirms buyer conviction",
      "Only look at the candle color",
    ];
    const correctIndex = 2;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Quick Quiz:",
          style: GoogleFonts.outfit(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF374151),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(options.length, (index) {
          final isSelected = state.selectedOptionIndex == index;
          return QuizOptionCard(
            text: options[index],
            isSelected: isSelected,
            isCorrect: isSelected && state.quizStatus == QuizStatus.correct,
            isIncorrect: isSelected && state.quizStatus == QuizStatus.incorrect,
            onTap: () => notifier.submitAnswer(index, correctIndex),
          );
        }),
      ],
    );
  }

  bool _canContinue(LessonState state) {
    if (state.currentStep == 2) {
      return state.quizStatus == QuizStatus.correct;
    }
    return true;
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 0:
        return "Candlestick Basics";
      case 1:
        return "The Hammer Pattern";
      case 2:
        return "Volume Confirmation";
      case 3:
        return "Entry Strategy";
      case 4:
        return "Risk Management";
      default:
        return "Lesson Complete!";
    }
  }

  String _getStepDescription(int step) {
    switch (step) {
      case 0:
        return "Every candle tells a story about the battle between buyers and sellers. Let's learn how to read them.";
      case 1:
        return "A Hammer has a small body and a long lower wick. It suggests that sellers tried to push prices down, but buyers fought back.";
      case 2:
        return "Don't just look at the candle! Volume is the secret ingredient that professional traders use.";
      case 3:
        return "Wait for the next candle to break above the hammer's high. That's your signal to enter.";
      case 4:
        return "Always set your stop-loss just below the lower wick of the hammer. Protect your capital!";
      default:
        return "You've mastered the basics of the Hammer pattern. You're one step closer to consistent trading!";
    }
  }

  String _getFinleyTip(int step) {
    switch (step) {
      case 0:
        return "Think of candlesticks as a footprint of market sentiment.";
      case 1:
        return "The longer the lower wick, the stronger the rejection of lower prices!";
      case 2:
        return "Which volume signal makes a hammer pattern more reliable?";
      case 3:
        return "Patience is a trader's best friend. Let the market prove its intent.";
      case 4:
        return "Traders who ignore stop-losses are just gamblers in suits.";
      default:
        return "Great job! Keep this streak going to unlock more advanced modules.";
    }
  }
}
