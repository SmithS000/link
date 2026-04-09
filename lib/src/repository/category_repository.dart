import 'package:link/src/services/category_service.dart';

import '../models/category_model.dart';

class CategoryRepository {
  final CategoryService _service = CategoryService();

  Future<List<CategoryModel>> getCategories() async {
    final data = await _service.fetchCategories();
    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<CategoryModel> addCategory(String name) async {
    final data = await _service.createCategory(name);
    return CategoryModel.fromJson(data);
  }

  Future<void> updateCategory(int id, String name) async {
    await _service.updateCategory(id, name);
  }

  Future<void> deleteCategory(int id) async {
    await _service.deleteCategory(id);
  }
}