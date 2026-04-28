import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/trading_lesson_models.dart';
import '../services/i_lesson_api_service.dart';

class LessonProvider extends AsyncNotifier<LessonState> {
  final ILessonApiService _apiService;

  LessonProvider({required ILessonApiService lessonService}) : _apiService = lessonService;

  @override
  FutureOr<LessonState> build() {
    return _apiService.fetchInitialState();
  }

  void nextStep() {
    final currentState = state.value;
    if (currentState != null && currentState.currentStep < currentState.totalSteps) {
      final nextStep = currentState.currentStep + 1;
      state = AsyncData(
        currentState.copyWith(
          currentStep: nextStep,
          xp: currentState.xp + 10,
          isCompleted: nextStep == currentState.totalSteps,
          selectedOptionIndex: null,
          quizStatus: QuizStatus.none,
        ),
      );
    }
  }

  void submitAnswer(int index, int correctIndex) {
    final currentState = state.value;
    if (currentState == null) return;

    if (index == correctIndex) {
      state = AsyncData(
        currentState.copyWith(
          selectedOptionIndex: index,
          quizStatus: QuizStatus.correct,
          xp: currentState.xp + 20,
        ),
      );
    } else {
      state = AsyncData(
        currentState.copyWith(selectedOptionIndex: index, quizStatus: QuizStatus.incorrect),
      );
    }
  }

  void reset() {
    state = const AsyncLoading();
    _apiService.fetchInitialState().then((newState) {
      state = AsyncData(newState);
    });
  }
}
