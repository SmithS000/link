import 'dart:convert';
import 'package:link/src/api/api_client.dart';

class TypeService {
  final String baseUrl = 'http://10.0.2.2:3000/api/event-types';

  Future<List<dynamic>> fetchTypes() async {
    final response = await ApiClient.get("/api/type/getAllTypes");

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load types');
    }
  }

  Future<Map<String, dynamic>> createType(String name) async {
    final response = await ApiClient.post("/api/type/createType", {
      "name": name,
    });
    return json.decode(response.body);
  }

  Future<void> updateType(int id, String name) async {
    await ApiClient.put("/api/type/updateType", {'id': id, 'name': name});
  }

  Future<void> deleteType(int id) async {
    await ApiClient.delete("/api/type/deleteType");
  }
}
