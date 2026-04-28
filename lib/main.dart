import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'features/trading_lesson/lesson_screen.dart';
import 'core/startup/startup_service.dart';
import 'core/enums/api_environment_enum.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Honor startup approach
  await StartUpService().initializeApp(environment: ApiEnvironmentEnum.dev);

  runApp(
    const ProviderScope(
      child: FalqorPrepApp(),
    ),
  );
}

class FalqorPrepApp extends StatelessWidget {
  const FalqorPrepApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Falqor Interview Prep',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF10B981),
          primary: const Color(0xFF10B981),
        ),
        textTheme: GoogleFonts.outfitTextTheme(
          Theme.of(context).textTheme,
        ),
        useMaterial3: true,
      ),
      home: const LessonScreen(),
    );
  }
}
