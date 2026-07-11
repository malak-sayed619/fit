import 'package:flutter/material.dart';

class FitBiteBottomBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const FitBiteBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color green = Color(0xFF4CAF50);
  static const Color lightGreen = Color(0xFFE8F5E9);

  static const List<Map<String, dynamic>> items = [
    {'icon': Icons.home_outlined, 'label': 'Home'},
    {'icon': Icons.grid_view_outlined, 'label': 'Categories'},
    {'icon': Icons.favorite_outline, 'label': 'Favorites'},
    {'icon': Icons.person_outline, 'label': 'Profile'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final selected = index == currentIndex;

              return GestureDetector(
                onTap: () => onTap(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? lightGreen : Colors.transparent,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        items[index]['icon'],
                        color: selected ? green : Colors.grey,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        items[index]['label'],
                        style: TextStyle(
                          fontSize: 11,
                          color: selected ? green : Colors.grey,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
