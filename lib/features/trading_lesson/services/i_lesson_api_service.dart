import '../models/trading_lesson_models.dart';

abstract class ILessonApiService {
  Future<LessonState> fetchInitialState();
}
