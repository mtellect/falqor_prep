import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class FinleyGuide extends StatelessWidget {
  final String message;

  const FinleyGuide({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Finley Avatar
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: Colors.blue[100],
            shape: BoxShape.circle,
            border: Border.all(color: Colors.blue[300]!, width: 2),
          ),
          child: const Center(
            child: Icon(Icons.psychology, color: Colors.blue),
          ),
        ).animate().scale(delay: 200.ms).fadeIn(),
        
        const SizedBox(width: 12),
        
        // Chat Bubble
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Finley",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ],
            ),
          ).animate().slideX(begin: 0.1, delay: 300.ms).fadeIn(),
        ),
      ],
    );
  }
}
