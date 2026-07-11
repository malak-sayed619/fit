class FeaturedMeal {
  final String name, calories, time, imageUrl;
  final bool isNew;
  const FeaturedMeal({
    required this.name,
    required this.calories,
    required this.time,
    required this.imageUrl,
    this.isNew = false,
  });
}
