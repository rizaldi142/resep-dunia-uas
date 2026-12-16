import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/meal.dart';
import '../models/meal_category.dart';
import '../models/meal_detail.dart';

/// Kelas yang bertugas berkomunikasi dengan API TheMealDB.
class MealService {
  static const String _host = 'www.themealdb.com';
  static const String _basePath = '/api/json/v1/1';

  /// Fungsi pembantu: kirim GET, cek status, dan ubah body menjadi Map.
  Future<Map<String, dynamic>> _get(
    String endpoint, [
    Map<String, String>? params,
  ]) async {
    final uri = Uri.https(_host, '$_basePath/$endpoint', params);
    final response = await http.get(uri).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Gagal memuat data (kode ${response.statusCode})');
    }
    return json.decode(response.body) as Map<String, dynamic>;
  }

  /// [UTS] Mencari resep berdasarkan nama.
  Future<List<Meal>> searchMeals(String query) async {
    final data = await _get('search.php', {'s': query});
    final list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// [UAS] Mengambil daftar kategori.
  Future<List<MealCategory>> getCategories() async {
    final data = await _get('categories.php');
    final list = data['categories'] as List<dynamic>? ?? [];
    return list
        .map((e) => MealCategory.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// [UAS] Mengambil resep berdasarkan kategori.
  Future<List<Meal>> getMealsByCategory(String category) async {
    final data = await _get('filter.php', {'c': category});
    final list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// [UAS] Mengambil detail satu resep berdasarkan id.
  Future<MealDetail> getMealDetail(String id) async {
    final data = await _get('lookup.php', {'i': id});
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) {
      throw Exception('Detail resep tidak ditemukan.');
    }
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }

  /// [UAS] Mengambil daftar negara/daerah asal masakan.
  Future<List<String>> getAreas() async {
    final data = await _get('list.php', {'a': 'list'});
    final list = data['meals'] as List<dynamic>? ?? [];
    final areas = list
        .map((e) => (e as Map<String, dynamic>)['strArea'] as String)
        .toList()
      ..sort();
    return areas;
  }

  /// [UAS] Mengambil resep berdasarkan negara/daerah asal.
  Future<List<Meal>> getMealsByArea(String area) async {
    final data = await _get('filter.php', {'a': area});
    final list = data['meals'] as List<dynamic>?;
    if (list == null) return [];
    return list.map((e) => Meal.fromJson(e as Map<String, dynamic>)).toList();
  }
}
