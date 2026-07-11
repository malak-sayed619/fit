import 'package:flutter/material.dart';

class FitBiteAppBar extends StatelessWidget {
  const FitBiteAppBar({super.key});

  static const Color green = Color(0xFF2A6D2A);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          const Icon(Icons.menu, size: 26),

          const Expanded(
            child: Center(
              child: Text(
                'FitBite',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: green,
                ),
              ),
            ),
          ),

          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=500',
            ),
          ),
        ],
      ),
    );
  }
}
