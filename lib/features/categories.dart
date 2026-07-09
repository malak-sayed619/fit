import 'package:flutter/material.dart';
import 'package:fitbite/widgets/bottombar.dart';
import 'package:fitbite/widgets/appbar.dart';

const _green = Color(0xFF2A6D2A);
const _lightGreen = Color(0xFFEAF2E8);
const _bgColor = Color(0xFFF0F5EF);

class DietCategory {
  final String name;
  final String mealsCount;
  final String imageUrl;
  final IconData icon;

  const DietCategory({
    required this.name,
    required this.mealsCount,
    required this.imageUrl,
    required this.icon,
  });
}

final dietCategories = [
  const DietCategory(
    name: 'Vegan',
    mealsCount: '840+ Meals',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
    icon: Icons.eco_outlined,
  ),
  const DietCategory(
    name: 'Keto',
    mealsCount: '520+ Meals',
    imageUrl:
        'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=400',
    icon: Icons.bolt,
  ),
  const DietCategory(
    name: 'Paleo',
    mealsCount: '310+ Meals',
    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=400',
    icon: Icons.open_in_full,
  ),
  const DietCategory(
    name: 'Low Carb',
    mealsCount: '670+ Meals',
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
    icon: Icons.crop_square,
  ),
  const DietCategory(
    name: 'Gluten-Free',
    mealsCount: '490+ Meals',
    imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=400',
    icon: Icons.verified_user_outlined,
  ),
  const DietCategory(
    name: 'Mediterranean',
    mealsCount: '1.2k+ Meals',
    imageUrl:
        'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=400',
    icon: Icons.spa_outlined,
  ),
];

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Padding:
    FitBiteAppBar();
    return Scaffold(
      body: Column(
        children: [
          const SafeArea(child: FitBiteAppBar()),
          Expanded(
            child: Container(
              color: _bgColor,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Explore Categories',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Find the perfect plan for your dietary goals',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 18),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 4),
                        ],
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: 'Search diet types...',
                          hintStyle: TextStyle(color: Colors.grey),
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: dietCategories.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.85,
                          ),
                      itemBuilder: (context, index) {
                        return _CategoryCard(category: dietCategories[index]);
                      },
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final DietCategory category;
  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    category.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(color: _lightGreen),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black.withOpacity(0.55),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Text(
                      category.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
