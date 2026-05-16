import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/food_model.dart';

class ApiService {
  static const String _baseUrl = 'https://corsproxy.io/?https://www.themealdb.com/api/json/v1/1';

  static Future<List<FoodModel>> fetchFoods({String query = ''}) async {
    try {
      final uri = Uri.parse('$_baseUrl/search.php?s=$query');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final meals = data['meals'];

        if (meals == null) return [];

        return (meals as List)
            .map((e) => FoodModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to fetch foods: $e');
    }
  }

  static Future<List<FoodModel>> fetchByCategory(String category) async {
    try {
      final uri = Uri.parse('$_baseUrl/filter.php?c=$category');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final meals = data['meals'];
        if (meals == null) return [];
        return (meals as List)
            .map((e) => FoodModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }
}
