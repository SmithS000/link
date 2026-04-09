import 'dart:convert';
import 'package:link/src/api/api_client.dart';

class BookmarkService {
  Future<List<dynamic>> fetchBookmarks(int userId) async {
    try {
      final response = await ApiClient.get(
        "/api/favourite/getUserBookmarks?userId=$userId",
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 200) {
        print(response.statusCode);
        print(response.body);
        if (body is List) return body;
        if (body["data"] != null) return body["data"];

        throw AppException("Invalid response format");
      } else {
        throw AppException(
          body["message"] ?? "Failed to fetch bookmarks",
          response.statusCode,
        );
      }
    } catch (e) {
      throw AppException("Network error: ${e.toString()}");
    }
  }

  ////////////////////////////////////////////////////////////////////////////////
  Future<void> createBookmark(int userId, int eventId) async {
    try {
      final response = await ApiClient.post("/api/favourite/addBookmark", {
        "userId": userId,
        "eventId": eventId,
      });

      final body = jsonDecode(response.body);
      print(response.statusCode);
      print(response.body);
      print("required fields for bookmark creation: $userId, $eventId");

      if (response.statusCode == 201 || response.statusCode == 200) {
        return;
      } else {
        String message = "Failed to create bookmark";

        if (body is Map && body["message"] != null) {
          message = body["message"];
        }

        throw AppException(message, response.statusCode);
      }
    } on FormatException catch (e) {
      throw AppException("Invalid JSON response: ${e.message}");
    } on AppException {
      rethrow;
    } catch (e) {
      throw AppException("Unexpected error: ${e.toString()}");
    }
  }

  /////////////////////////////////////////////////////////////////////////////////

  Future<void> deleteBookmark(int id) async {
    try {
      final response = await ApiClient.delete(
        "/api/favourite/removeBookmark/$id",
      );

      print(response.statusCode);
      print(response.body);
      print("required fields for bookmark creation: $id");

      if (response.statusCode != 200) {
        final body = jsonDecode(response.body);
        throw AppException(body["message"] ?? "Failed to delete bookmark");
      }
    } catch (e) {
      throw AppException("Delete error: ${e.toString()}");
    }
  }

  //////////////////////////////////////////////////////////////////////////////

}

class AppException implements Exception {
  final String message;
  final int? statusCode;

  AppException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}
