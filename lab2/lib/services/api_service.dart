import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_summary.dart';
import '../models/meal_detail.dart';

class ApiService {
  static const base = 'https://www.themealdb.com/api/json/v1/1';

  static Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$base/categories.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final list = body['categories'] as List;
      return list.map((e) => Category.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<List<MealSummary>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$base/filter.php?c=$category');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final meals = body['meals'] as List?;
      if (meals == null) return [];
      return meals.map((e) => MealSummary.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load meals for category');
    }
  }

  static Future<List<MealSummary>> searchMeals(String query) async {
    final url = Uri.parse('$base/search.php?s=$query');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final meals = body['meals'] as List?;
      if (meals == null) return [];
      return meals.map((e) => MealSummary.fromJson(e)).toList();
    } else {
      throw Exception('Failed search');
    }
  }

  static Future<MealDetail?> fetchMealDetail(String id) async {
    final url = Uri.parse('$base/lookup.php?i=$id');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final meals = body['meals'] as List?;
      if (meals == null || meals.isEmpty) return null;
      return MealDetail.fromJson(meals.first);
    } else {
      throw Exception('Failed to load meal detail');
    }
  }

  static Future<MealDetail?> fetchRandomMeal() async {
    final url = Uri.parse('$base/random.php');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final body = json.decode(res.body);
      final meals = body['meals'] as List?;
      if (meals == null || meals.isEmpty) return null;
      return MealDetail.fromJson(meals.first);
    } else {
      throw Exception('Failed to load random meal');
    }
  }
}
