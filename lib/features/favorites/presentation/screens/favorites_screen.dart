import 'package:flutter/material.dart';
import 'package:fitbite/core/widgets/bottombar.dart';
import 'package:fitbite/core/widgets/appbar.dart';

class FavoriteMealCard extends StatelessWidget {
  final String image;
  final String name;
  final int calories;

  const FavoriteMealCard({
    super.key,
    required this.image,
    required this.name,
    required this.calories,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
                child: Image.network(
                  image,
                  height: 190,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite_border,
                    color: Colors.green,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          size: 16,
                          color: Colors.grey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$calories kcal',
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.shopping_cart,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 246, 248, 245),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          children: const [
            Text(
              'Your Favorites',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 4),
            Text(
              'Quickly reorder the meals you love the most.',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 16),

            FavoriteMealCard(
              image:
                  'https://images.unsplash.com/photo-1547592180-85f173990554?w=400',

              name: 'Salmon Harvest Bowl',
              calories: 450,
            ),
            FavoriteMealCard(
              image:
                  'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=400',

              name: 'Truffle Mushroom Risotto',
              calories: 380,
            ),
            FavoriteMealCard(
              image:
                  'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',

              name: 'Berry Vitality Bowl',
              calories: 310,
            ),
            FavoriteMealCard(
              image:
                  'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',

              name: 'Lemon Quinoa Chicken',
              calories: 520,
            ),
          ],
        ),
      ),
    );
  }
}
