# Falqor Interview Preparation: Gamified Trading Lesson

This project is a representative feature of the Falqor app—a gamified trading education module—built to prepare for the Senior Flutter Developer interview.

## Core Features
1. **Animated XP Progress Bar**: A Duolingo-style bar with `Curves.easeOutBack` easing.
2. **Interactive Lesson Engine**: Powered by Riverpod for state management.
3. **Finley AI Guide**: An animated assistant providing context-aware tips.
4. **Clean Architecture**: Modular widgets and providers for scalability.

## Tech Stack
- **Framework**: Flutter 3.x
- **State Management**: Riverpod (Notifier/ProviderScope)
- **Animations**: `flutter_animate` & `TweenAnimationBuilder`
- **Typography**: Google Fonts (Outfit)

## Project Structure
- `lib/main.dart`: Entry point and theme config.
- `lib/screens/lesson_screen.dart`: Main lesson UI.
- `lib/providers/lesson_provider.dart`: State logic for progress and XP.
- `lib/widgets/animated_progress_bar.dart`: Custom progress widget.
- `lib/widgets/finley_guide.dart`: AI sidekick widget.

---
*Built as part of the interview preparation journey.*
