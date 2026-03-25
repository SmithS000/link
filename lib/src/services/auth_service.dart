import 'dart:convert';

import 'package:link/src/api/api_client.dart';

class AuthService {
  //1 login
  ///////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await ApiClient.post("/api/auth/login", {
        "email": email,
        "password": password,
      });

      print("status code: ${response.statusCode}");
      print("status code: ${response.body}");
      print("response: $response");

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? "Login failed");
      }
    } catch (e) {
       print("Login error: $e");
      throw Exception("An error occurred while logging in");
    }
  }

  //2 register
  //////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> resgister(
    String firstname,
    String lastname,
    String email,
    String password,
    double latitude,
    double longitude,
  ) async {
    try {
      final response = await ApiClient.post("/api/auth/register", {
        "firstname": firstname,
        "lastname": lastname,
        "email": email,
        "password": password,
        "latitude": latitude,
        "longitude": longitude,
      });
      print("status code: ${response.statusCode}");
      print("status code: ${response.body}");
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        return data;
      } else {
        throw Exception(data['message'] ?? "Registration failed");
      }
    } catch (e) {
      throw Exception("Registration error: $e");
    }
  }

  //4 refresh token
  //////////////////////////////////////////////////////////////////////////////

  //5 google sign in
  //////////////////////////////////////////////////////////////////////////////
  Future<Map<String, dynamic>> googleSignIn(String idToken) async {
    try {
      final response = await ApiClient.post("/api/auth/googleSignIn", {
        "idToken": idToken,
      });
      print("status code: ${response.statusCode}");
      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        return data;
      } else {
        throw Exception(data['message'] ?? "Google Sign In failed");
      }
    } catch (e) {
      throw Exception("Google Sign In error: $e");
    }
  }

  //6 forgot password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> forgotPassword(String email) async {
    try {
      final response = await ApiClient.post("/api/auth/forgetPassword", {
        "email": email,
      });

      if (response.statusCode != 200) {
        print("status code: ${response.statusCode}");
        final data = jsonDecode(response.body);
        throw Exception(data['message'] ?? "Forgot password failed");
      }
    } catch (e) {
      throw Exception("Forgot password error: $e");
    }
  }

  //7 reset password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> resetPassword(
    String token,
    String newPassword,
    String otp,
  ) async {
    try {
      final response = await ApiClient.post("/api/auth/resetPassword", {
        "token": token,
        "newPassword": newPassword,
        "otp": otp,
      });

      if (response.statusCode != 200) {
        final data = jsonDecode(response.body);
        throw Exception(data['message'] ?? "Reset password failed");
      }
    } catch (e) {
      throw Exception("Reset password error: $e");
    }
  }

  //refresh  access token
  //////////////////////////////////////////////////////////////////////////////
  Future<String?> refreshAccessToken() async {
    try {
      final response = await ApiClient.refreshAccessToken();

      if (response == null) {
        throw Exception("No refresh token available");
      }

      return response;
    } catch (e) {
      throw Exception("Failed to refresh access token: $e");
    }
  }
}
