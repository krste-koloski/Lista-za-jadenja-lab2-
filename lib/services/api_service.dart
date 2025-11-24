import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const String base = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('\$base/categories.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List categories = data['categories'] ?? [];
      return categories.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('\$base/filter.php?c=\$category');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List meals = data['meals'] ?? [];
      return meals.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load meals for \$category');
    }
  }

  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse('\$base/search.php?s=\$query');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List? meals = data['meals'];
      if (meals == null) return [];
      return meals.map((e) => Meal.fromJson(e)).toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  Future<MealDetail> fetchMealDetail(String id) async {
    final url = Uri.parse('\$base/lookup.php?i=\$id');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List meals = data['meals'] ?? [];
      if (meals.isEmpty) throw Exception('Meal not found');
      return MealDetail.fromJson(meals.first);
    } else {
      throw Exception('Failed to load meal detail');
    }
  }

  Future<MealDetail> fetchRandomMeal() async {
    final url = Uri.parse('\$base/random.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List meals = data['meals'] ?? [];
      if (meals.isEmpty) throw Exception('No random meal');
      return MealDetail.fromJson(meals.first);
    } else {
      throw Exception('Failed to load random meal');
    }
  }
}
