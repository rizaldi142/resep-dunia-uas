/// Model detail lengkap satu resep.
class MealDetail {
  final String id;
  final String name;
  final String category;
  final String area;
  final String instructions;
  final String thumbnail;
  final String? youtube;
  final List<String> ingredients; // gabungan takaran + bahan

  MealDetail({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.ingredients,
    this.youtube,
  });

  factory MealDetail.fromJson(Map<String, dynamic> json) {
    // API menyimpan bahan sebagai strIngredient1..20 dan strMeasure1..20
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (ingredient.isNotEmpty) {
        ingredients.add(measure.isEmpty ? ingredient : '$measure $ingredient');
      }
    }

    final yt = (json['strYoutube'] as String?)?.trim();

    return MealDetail(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      category: (json['strCategory'] as String?) ?? '-',
      area: (json['strArea'] as String?) ?? '-',
      instructions: (json['strInstructions'] as String?) ?? '',
      thumbnail: json['strMealThumb'] as String,
      youtube: (yt == null || yt.isEmpty) ? null : yt,
      ingredients: ingredients,
    );
  }
}
