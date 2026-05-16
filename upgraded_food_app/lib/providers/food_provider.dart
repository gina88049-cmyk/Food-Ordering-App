import 'package:flutter/foundation.dart';
import '../models/food_model.dart';
import '../services/api_service.dart';

class FoodProvider extends ChangeNotifier {
  List<FoodModel> _foods = [];
  List<FoodModel> _filtered = [];
  bool _isLoading = false;
  String _error = '';
  String _selectedCategory = 'All';

  List<FoodModel> get foods => _filtered;
  bool get isLoading => _isLoading;
  String get error => _error;
  String get selectedCategory => _selectedCategory;

  final List<String> categories = [
    'All', 'Beef', 'Chicken', 'Dessert', 'Pasta', 'Seafood', 'Vegetarian',
  ];

  Future<void> loadFoods() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _foods = await ApiService.fetchFoods();
      _filtered = _foods;
    } catch (e) {
      _error = 'Failed to load foods. Please check your connection.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void search(String query) {
    if (query.isEmpty) {
      _filtered = _foods;
    } else {
      _filtered = _foods
          .where((f) => f.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }

  Future<void> selectCategory(String category) async {
    _selectedCategory = category;
    notifyListeners();

    if (category == 'All') {
      _filtered = _foods;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    try {
      final result = await ApiService.fetchByCategory(category);
      _filtered = result;
    } catch (_) {
      _filtered = _foods.where((f) => f.category == category).toList();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
