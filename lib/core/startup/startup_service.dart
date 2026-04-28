import 'package:falqor_prep/core/enums/api_environment_enum.dart';
import 'package:falqor_prep/features/trading_lesson/models/trading_lesson_models.dart';
import 'package:falqor_prep/features/trading_lesson/providers/lesson_provider.dart';
import 'package:falqor_prep/features/trading_lesson/services/i_lesson_api_service.dart';
import 'package:falqor_prep/features/trading_lesson/services/lesson_api_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'i_startup_service.dart';

final GetIt getIt = GetIt.instance;

class StartUpService implements IStartUpService {
  @override
  Future<void> initializeApp({required ApiEnvironmentEnum environment}) async {
    await registerNetwork();
    await registerServices(environment: environment);
    await registerControllers();
    await registerRoutes();
  }

  @override
  Future<void> registerServices({required ApiEnvironmentEnum environment}) async {
    getIt.registerLazySingleton<ILessonApiService>(() => LessonApiService());
  }

  @override
  Future<void> registerControllers() async {
    // Register Riverpod notifiers if needed in GetIt, or other controllers
  }

  @override
  Future<void> registerNetwork() async {
    // Setup API clients, interceptors, etc.
  }

  @override
  Future<void> registerRoutes() async {
    // Initialize navigation service if using one
  }

  @override
  Future<void> onLoginAction() async {}

  @override
  Future<void> onLogoutAction() async {}

  @override
  Future<void> onRefreshAction() async {}
}

// Global Providers
final lessonProvider = AsyncNotifierProvider<LessonProvider, LessonState>(() {
  return LessonProvider(lessonService: getIt<ILessonApiService>());
});
