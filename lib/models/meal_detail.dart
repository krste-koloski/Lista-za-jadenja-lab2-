class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String youtube;
  final Map<String, String> ingredients; // ingredient -> measure

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.youtube,
    required this.ingredients,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    // Gather ingredients and measures (up to 20)
    final Map<String, String> ingreds = {};
    for (int i = 1; i <= 20; i++) {
      final ing = json['strIngredient\$i'];
      final meas = json['strMeasure\$i'];
      if (ing != null && ing.toString().trim().isNotEmpty) {
        ingreds[ing.toString().trim()] = (meas ?? '').toString().trim();
      }
    }

    return MealDetail(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      youtube: json['strYoutube'] ?? '',
      ingredients: ingreds,
    );
  }
}
