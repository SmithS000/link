import 'dart:convert';
import 'package:link/src/api/api_client.dart';

class CategoryService {

  Future<List<dynamic>> fetchCategories() async {
    final response = await ApiClient.get("/api/category/getAllCategory");

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<Map<String, dynamic>> createCategory(String name) async {
    final response = await ApiClient.post("/api/category/createCategory", {
      "name": name,
    });
    return json.decode(response.body);
  }

  Future<void> updateCategory(int id, String name) async {
    await ApiClient.put("/api/category/updateCategory", {
      "id": id,
      "category_name": name,
    });
  }

  Future<void> deleteCategory(int id) async {
    await ApiClient.delete("/api/category/deleteCategory");
  }
}

