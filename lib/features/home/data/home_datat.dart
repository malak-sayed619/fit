import 'package:fitbite/features/home/data/meal_data_class.dart';
import 'package:fitbite/features/home/data/menau_data_class.dart';
import 'package:flutter/material.dart';

final featuredMeals = [
  const FeaturedMeal(
    name: 'Mediterranean Quinoa',
    calories: '420 kcal',
    time: '15 min',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400',
    isNew: true,
  ),
  const FeaturedMeal(
    name: 'Zesty Salmon Bowl',
    calories: '510 kcal',
    time: '20 min',
    imageUrl:
        'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=400',
  ),
  const FeaturedMeal(
    name: 'Green Goddess Salad',
    calories: '380 kcal',
    time: '10 min',
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=400',
    isNew: true,
  ),
];

final allMeals = [
  const MealItem(
    name: 'Rainbow Buddha Bowl',
    calories: '380 kcal',
    price: '\$14.50',
    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=300',
    category: 'Salads',
  ),
  const MealItem(
    name: 'Caesar Salad Wrap',
    calories: '310 kcal',
    price: '\$11.50',
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=300',
    category: 'Salads',
  ),
  const MealItem(
    name: 'Garden Fresh Salad',
    calories: '280 kcal',
    price: '\$10.00',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=300',
    category: 'Salads',
  ),
  const MealItem(
    name: 'Keto Avocado Bowl',
    calories: '520 kcal',
    price: '\$15.00',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=300',
    category: 'Keto',
  ),
  const MealItem(
    name: 'Keto Egg Salad',
    calories: '410 kcal',
    price: '\$10.50',
    imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=300',
    category: 'Keto',
  ),
  const MealItem(
    name: 'Keto Bacon Wrap',
    calories: '480 kcal',
    price: '\$13.80',
    imageUrl:
        'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=300',
    category: 'Keto',
  ),
  const MealItem(
    name: 'Spiced Lentil Stew',
    calories: '320 kcal',
    price: '\$12.00',
    imageUrl: 'https://images.unsplash.com/photo-1547592180-85f173990554?w=300',
    category: 'Vegan',
  ),
  const MealItem(
    name: 'Vegan Mushroom Stir Fry',
    calories: '290 kcal',
    price: '\$13.00',
    imageUrl:
        'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=300',
    category: 'Vegan',
  ),
  const MealItem(
    name: 'Tofu Buddha Bowl',
    calories: '340 kcal',
    price: '\$14.00',
    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=300',
    category: 'Vegan',
  ),
  const MealItem(
    name: 'Grilled Almond Chicken',
    calories: '450 kcal',
    price: '\$16.20',
    imageUrl:
        'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=300',
    category: 'High Protein',
  ),
  const MealItem(
    name: 'Protein Power Bowl',
    calories: '580 kcal',
    price: '\$17.00',
    imageUrl:
        'https://images.unsplash.com/photo-1490645935967-10de6ba17061?w=300',
    category: 'High Protein',
  ),
  const MealItem(
    name: 'Beef & Quinoa Bowl',
    calories: '610 kcal',
    price: '\$18.50',
    imageUrl: 'https://images.unsplash.com/photo-1546793665-c74683f339c1?w=300',
    category: 'High Protein',
  ),
];

final categories = [
  {'name': 'Salads', 'icon': Icons.eco_outlined},
  {'name': 'Keto', 'icon': Icons.set_meal},
  {'name': 'Vegan', 'icon': Icons.grass},
  {'name': 'High Protein', 'icon': Icons.fitness_center},
];
