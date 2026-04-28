enum QuizStatus { none, correct, incorrect }

class LessonState {
  final int currentStep;
  final int totalSteps;
  final int xp;
  final bool isCompleted;
  final int? selectedOptionIndex;
  final QuizStatus quizStatus;

  LessonState({
    required this.currentStep,
    required this.totalSteps,
    this.xp = 0,
    this.isCompleted = false,
    this.selectedOptionIndex,
    this.quizStatus = QuizStatus.none,
  });

  double get progress => currentStep / totalSteps;

  LessonState copyWith({
    int? currentStep,
    int? totalSteps,
    int? xp,
    bool? isCompleted,
    int? selectedOptionIndex,
    QuizStatus? quizStatus,
  }) {
    return LessonState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      xp: xp ?? this.xp,
      isCompleted: isCompleted ?? this.isCompleted,
      selectedOptionIndex: selectedOptionIndex ?? this.selectedOptionIndex,
      quizStatus: quizStatus ?? this.quizStatus,
    );
  }
}
