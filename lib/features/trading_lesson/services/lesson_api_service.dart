import '../models/trading_lesson_models.dart';
import 'i_lesson_api_service.dart';

class LessonApiService implements ILessonApiService {
  @override
  Future<LessonState> fetchInitialState() async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));
    return LessonState(currentStep: 0, totalSteps: 5);
  }
}
