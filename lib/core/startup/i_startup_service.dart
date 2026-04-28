import 'dart:async';
import '../enums/api_environment_enum.dart';

abstract class IStartUpService {
  Future<void> initializeApp({required ApiEnvironmentEnum environment});
  Future<void> registerControllers();
  Future<void> registerServices({required ApiEnvironmentEnum environment});
  Future<void> registerNetwork();
  Future<void> onLoginAction();
  Future<void> onLogoutAction();
  Future<void> onRefreshAction();
  Future<void> registerRoutes();
}
