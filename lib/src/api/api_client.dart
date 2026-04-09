import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:link/src/helpers/secure_storage.dart';

//Handles HTTP requests only.

class ApiClient {
  static const String baseUrl = "http://192.168.0.17:3000";

  //////////////////////////////////////////////////////////////////////////////
  static Future<http.Response> get(String path) async {
    try {
      final secure = SecureStorage();
      String? token = await secure.getAccessToken();

      if (token == null) {
        throw Exception("No access token found. Please login.");
      }

      print("Access token: $token");

      final response = await http.get(
        Uri.parse("$baseUrl$path"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      // Token expired → refresh
      if (response.statusCode == 401) {
        print("Access token expired. Refreshing...");

        final newToken = await refreshAccessToken();

        if (newToken == null) {
          await secure.clearToken();
          throw Exception("Session expired. Please login again.");
        }

        // Save new access token only
        await secure.saveAccessToken(newToken);

        // Retry request once
        return await http.get(
          Uri.parse("$baseUrl$path"),
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $newToken",
          },
        );
      }

      return response;
    } catch (e) {
      throw Exception("Failed to make GET request: $e");
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  static Future<http.Response> post(
    String path,
    Map<String, dynamic> body,
  ) async {
    try {
      final secure = SecureStorage();
      String? token = await secure.getAccessToken();

      print("token $token");
      return http.post(
        Uri.parse("$baseUrl$path"),
        body: jsonEncode(body),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
    } catch (e) {
      throw Exception("Failed to make POST request: $e");
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  static Future<http.Response> put(
    String path,
    Map<String, dynamic> body,
  ) async {
    try {
      final secure = SecureStorage();
      String? token = await secure.getAccessToken();

      return http.put(
        Uri.parse("$baseUrl$path"),
        body: jsonEncode(body),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
    } catch (e) {
      throw Exception("Failed to make PUT request: $e");
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  static Future<http.Response> delete(String path) async {
    try {
      final secure = SecureStorage();
      String? token = await secure.getAccessToken();

      return http.delete(
        Uri.parse("$baseUrl$path"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );
    } catch (e) {
      throw Exception("Failed to make DELETE request: $e");
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  static Future<String?> refreshAccessToken() async {
    try {
      final secure = SecureStorage();
      String? refreshToken = await secure.getRefreshToken();

      if (refreshToken == null) {
        throw Exception("No refresh token available");
      }

      final response = await http.post(
        Uri.parse("$baseUrl/api/auth/refreshToken"),
        body: jsonEncode({"refreshToken": refreshToken}),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final newAccessToken =
            data['accessToken'] ?? data['data']?['accessToken'];
        final newRefreshToken = data['refreshToken'] ?? refreshToken;

        if (newAccessToken == null) {
          throw Exception("Failed to refresh access token");
        }

        await secure.saveToken(newAccessToken, newRefreshToken);
        return newAccessToken;
      } else {
        await secure.clearToken();
        return null;
      }
    } catch (e) {
      throw Exception("Failed to refresh token: $e");
    }
  }

  ///
  static Future<http.Response> deleteBY(
  String path,
  Map<String, dynamic> body,
) async {
  final secure = SecureStorage();
  String? token = await secure.getAccessToken();

  return http.delete(
    Uri.parse("$baseUrl$path"),
    headers: {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token", 
    },
    body: jsonEncode(body),
  );
}
}
