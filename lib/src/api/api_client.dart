import 'dart:convert';

import 'package:http/http.dart' as http;

//Handles HTTP requests only.

class ApiClient {
  static const String baseUrl = "http://10.0.2.2:3000";

  static Future<http.Response> get(String path) {
    return http.get(Uri.parse("$baseUrl$path"));
  }

  static Future<http.Response> post(String path, Map<String, dynamic> body) {
    return http.post(
      Uri.parse("$baseUrl$path"),
      body: jsonEncode(body),
      headers: {"content Type": "application/json"},
    );
  }

  static Future<http.Response> put(String path, Map<String, dynamic> body) {
    return http.put(
      Uri.parse("$baseUrl$path"),
      body: jsonEncode(body),
      headers: {"content Type": "application/json"},
    );
  }

  static Future<http.Response> delete(String path) {
    return http.delete(Uri.parse("$baseUrl$path"));
  }
}
