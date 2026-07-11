import 'package:flutter/material.dart';

class MealDetailScreen extends StatelessWidget {
  final String imageUrl;
  final String title;
  final int calories;
  final double price;

  final List<String> tags;
  final int carbs;
  final int protein;
  final int fat;
  final String description;
  final List<String> ingredients;

  const MealDetailScreen({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.calories,
    required this.price,
    this.tags = const [],
    this.carbs = 67,
    this.protein = 100,
    this.fat = 45,
    this.description = '',
    this.ingredients = const [],
  });

  static const Color _bgColor = Color(0xFFEFF3EA);
  static const Color _greenAccent = Color(0xFF1F3D2B);
  static const Color _addToCartColor = Color(0xFF16341F);

  @override
  Widget build(BuildContext context) {
    final desc = description.isNotEmpty
        ? description
        : 'A delicious and balanced meal, freshly prepared with quality '
              'ingredients to keep you full and energized.';

    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Text(title, style: const TextStyle(color: Colors.black87)),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  imageUrl,
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 250,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 48,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              if (tags.isNotEmpty) ...[
                Wrap(
                  spacing: 8,
                  children: tags.map((tag) => _Tag(label: tag)).toList(),
                ),
                const SizedBox(height: 12),
              ],

              Text(
                title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: _NutrientCard(
                      value: '$calories',
                      label: 'kcal',
                      valueColor: _greenAccent,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _NutrientCard(value: '${carbs}g', label: 'Carbs'),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _NutrientCard(
                      value: '${protein}g',
                      label: 'Protein',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _NutrientCard(value: '${fat}g', label: 'Fat'),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              const Text(
                'About this meal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                desc,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.grey.shade700,
                ),
              ),

              if (ingredients.isNotEmpty) ...[
                const SizedBox(height: 24),
                const Text(
                  'Key Ingredients',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ingredients
                      .map((i) => _IngredientChip(label: i))
                      .toList(),
                ),
              ],
              const SizedBox(height: 24),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('تمت إضافة $title للسلة')),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _addToCartColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    'Add to Cart  •  \$${price.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  final String label;
  const _Tag({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFD8E8D5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF2F5233),
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

class _NutrientCard extends StatelessWidget {
  final String value;
  final String label;
  final Color valueColor;

  const _NutrientCard({
    required this.value,
    required this.label,
    this.valueColor = Colors.black87,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: valueColor,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}

class _IngredientChip extends StatelessWidget {
  final String label;
  const _IngredientChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.eco, size: 16, color: Color(0xFF3E7C4A)),
          const SizedBox(width: 6),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }
}
