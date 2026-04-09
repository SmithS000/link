import 'package:flutter/material.dart';
import 'package:link/src/repository/category_repository.dart';
import '../models/category_model.dart';

class CategoryProvider with ChangeNotifier {
  final CategoryRepository _repo = CategoryRepository();

  List<CategoryModel> _categories = [];
  List<String> _categoryNames = [];
  bool _isLoading = false;

  List<String> get categoryNames => _categoryNames;
  List<CategoryModel> get categories => _categories;

  bool get isLoading => _isLoading;
  String? _error;
  get error => _error;


  Future<void> fetchCategories() async {
    _isLoading = true;
    notifyListeners();

    try {
      _categories = await _repo.getCategories();

      _categoryNames = _categories
      .map((c) => c.categoryName)
      .toList();

     _error = null;
  } catch (e) {
    _error = e.toString();
    _categories = [];
    debugPrint("Category load failed: $e");
      print(e);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCategory(String name) async {
    final newCategory = await _repo.addCategory(name);
    _categories.add(newCategory);
    notifyListeners();
  }

  Future<void> updateCategory(int id, String name) async {
    await _repo.updateCategory(id, name);
    await fetchCategories();
  }

  Future<void> deleteCategory(int id) async {
    await _repo.deleteCategory(id);
    _categories.removeWhere((c) => c.id == id);
    notifyListeners();
  }
}
