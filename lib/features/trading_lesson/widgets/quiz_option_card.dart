import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

class QuizOptionCard extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect;
  final bool isIncorrect;
  final VoidCallback onTap;

  const QuizOptionCard({
    super.key,
    required this.text,
    required this.isSelected,
    required this.isCorrect,
    required this.isIncorrect,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor = Colors.grey[300]!;
    Color backgroundColor = Colors.white;
    Color textColor = const Color(0xFF1F2937);

    if (isCorrect) {
      borderColor = const Color(0xFF10B981);
      backgroundColor = const Color(0xFFECFDF5);
      textColor = const Color(0xFF065F46);
    } else if (isIncorrect) {
      borderColor = const Color(0xFFEF4444);
      backgroundColor = const Color(0xFFFEF2F2);
      textColor = const Color(0xFF991B1B);
    } else if (isSelected) {
      borderColor = const Color(0xFF3B82F6);
      backgroundColor = const Color(0xFFEFF6FF);
    }

    return GestureDetector(
      onTap: () {
        if (!isCorrect) {
          HapticFeedback.lightImpact();
          onTap();
        }
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            if (isSelected && !isCorrect && !isIncorrect)
              BoxShadow(
                color: Colors.blue.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
          ],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            if (isCorrect)
              const Icon(Icons.check_circle, color: Color(0xFF10B981))
            else if (isIncorrect)
              const Icon(Icons.error, color: Color(0xFFEF4444)),
          ],
        ),
      )
          .animate(target: isCorrect ? 1 : 0)
          .scale(
            begin: const Offset(1, 1),
            end: const Offset(1.02, 1.02),
            duration: 200.ms,
            curve: Curves.easeOutBack,
          )
          .animate(target: isIncorrect ? 1 : 0)
          .shake(hz: 4, duration: 400.ms, curve: Curves.easeInOut),
    );
  }
}
