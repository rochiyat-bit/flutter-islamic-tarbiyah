import 'package:flutter/foundation.dart';
import '../database/database_helper.dart';
import '../models/category.dart';

class CategoryProvider with ChangeNotifier {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<Category> _categories = [];
  Map<int, double> _categoryProgress = {};
  bool _isLoading = false;
  String? _error;

  List<Category> get categories => _categories;
  Map<int, double> get categoryProgress => _categoryProgress;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // Load all categories
  Future<void> loadCategories() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _categories = await _dbHelper.getAllCategories();
      await loadCategoryProgress();
      _error = null;
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load category progress
  Future<void> loadCategoryProgress() async {
    try {
      _categoryProgress = await _dbHelper.getCategoryProgress();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Get category by ID
  Category? getCategoryById(int id) {
    try {
      return _categories.firstWhere((category) => category.id == id);
    } catch (e) {
      return null;
    }
  }

  // Get progress for a specific category
  double getProgressForCategory(int categoryId) {
    return _categoryProgress[categoryId] ?? 0.0;
  }

  // Add new category
  Future<void> addCategory(Category category) async {
    try {
      final id = await _dbHelper.insertCategory(category);
      await loadCategories();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Update category
  Future<void> updateCategory(Category category) async {
    try {
      await _dbHelper.updateCategory(category);
      await loadCategories();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Delete category
  Future<void> deleteCategory(int id) async {
    try {
      await _dbHelper.deleteCategory(id);
      await loadCategories();
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Refresh data
  Future<void> refresh() async {
    await loadCategories();
  }
}
