// services/user_service.dart
import 'dart:convert';
import '../api/api_client.dart';
import '../models/user_model.dart';

class UserService {
  Future<UserModel> updateUserProfile({
    required String firstname,
    required String lastname,
    required int phone,
    required String profileUrl,
    required String bio,
  }) async {
    try {
      final response = await ApiClient.put("/api/user/updateProfile", {
        "firstname": firstname,
        "lastname": lastname,
        "phone": phone,
        "profile_image_url": profileUrl,
        "bio": bio,
      });

      final data = jsonDecode(response.body);

      print("UPDATE PROFILE → ${response.statusCode}");
      print("RESPONSE → $data");

      if (response.statusCode == 200) {
        return UserModel.fromJSON(data["data"]["user"]);
      } else {
        throw Exception(data['message'] ?? "Failed to update profile");
      }
    } catch (e) {
      throw Exception("Update profile error: $e");
    }
  }

  Future<UserModel> fetchProfile() async {
    try {
      final response = await ApiClient.get("/api/user/getProfile",
      );

      final data = jsonDecode(response.body);

      print("FETCH PROFILE → ${response.statusCode}");
      print("RESPONSE → $data");

      if (response.statusCode == 200) {
        // Parse JSON into UserModel
        return UserModel.fromJSON(data["data"]);
      } else {
        throw Exception(data['message'] ?? "Failed to fetch profile");
      }
    } catch (e) {
      throw Exception("Fetch profile error: $e");
    }
  }
}
