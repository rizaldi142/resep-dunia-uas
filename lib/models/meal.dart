/// Model satu resep untuk daftar (hasil pencarian / filter kategori).
class Meal {
  final String id;
  final String name;
  final String thumbnail;
  final String? category; // hanya ada pada hasil search.php
  final String? area; // hanya ada pada hasil search.php

  Meal({
    required this.id,
    required this.name,
    required this.thumbnail,
    this.category,
    this.area,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      thumbnail: json['strMealThumb'] as String,
      category: json['strCategory'] as String?,
      area: json['strArea'] as String?,
    );
  }
}
