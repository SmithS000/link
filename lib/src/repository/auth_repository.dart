import 'dart:convert';

import 'package:http/http.dart';
import 'package:link/src/api/api_client.dart';
import 'package:link/src/helpers/secure_storage.dart';
import 'package:link/src/models/user_model.dart';
import 'package:link/src/services/auth_service.dart';

class AuthRepository {
  //1 login
  //////////////////////////////////////////////////////////////////////////////
  Future<UserModel> fetchLogin(String email, String password) async {
    final response = await AuthService().login(email, password);
    print("response repository: $response");

    final data = response["data"];

    final accessToken = data["accessToken"];
    final refreshToken = data["refreshToken"];

    if (accessToken == null || refreshToken == null) {
      throw Exception("Login failed: Tokens missing");
    }

    final userJson = data["user"];
    final user = UserModel.fromJSON(userJson);

    // Save both tokens securely
    await SecureStorage().saveToken(accessToken, refreshToken);
    await SecureStorage().saveUser(user);

    print("Access token: $accessToken");
    print("Refresh token: $refreshToken");
    print("userJson: $userJson");

    return user;
  }

  //2 resgiration
  //////////////////////////////////////////////////////////////////////////////
  Future<UserModel> fetchRegistration(
    String firstname,
    String lastname,
    String email,
    String password,
    double latitude,
    double longitude,
  ) async {
    final response = await AuthService().resgister(
      firstname,
      lastname,
      email,
      password,
      latitude,
      longitude,
    );

    final data = response["data"];

    final accessToken = data["accessToken"];
    final refreshToken = data["refreshToken"];

    if (accessToken == null || refreshToken == null) {
      throw Exception("Registration failed: Tokens missing");
    }

    final userJson = data["user"];

    // Save both tokens securely
    await SecureStorage().saveToken(accessToken, refreshToken);

    print("Access token: $accessToken");
    print("Refresh token: $refreshToken");

    return UserModel.fromJSON(userJson);
  }

  //3 logout
  //////////////////////////////////////////////////////////////////////////////
  Future<void> logout() async {
    await SecureStorage().clearToken();
  }

  //4 refresh token
  //////////////////////////////////////////////////////////////////////////////
  Future<String?> refreshToken() async {
    return await SecureStorage().getRefreshToken();
  }

  //google login
  //////////////////////////////////////////////////////////////////////////////
  Future<UserModel> googleSignIn(String idToken) async {
    final response = await AuthService().googleSignIn(idToken);

    final data = response["data"];

    final token = data["token"];
    final userJson = data["user"];

    await SecureStorage().saveToken(token, token);

    return UserModel.fromJSON(userJson);
  }

  //forget password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> forgetPassword(String email) async {
    try {
      await ApiClient.post("/api/auth/forget-password", {"email": email});
    } catch (e) {
      throw Exception("An error occurred while requesting password reset");
    }
  }

  //reset password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> resetPassword(
    String token,
    String newPassword,
    String otp,
  ) async {
    try {
      await ApiClient.post("/api/auth/reset-password", {
        "token": token,
        "newPassword": newPassword,
        "otp": otp,
      });
    } catch (e) {
      throw Exception("An error occurred while resetting password");
    }
  }

  //refresh access token
  //////////////////////////////////////////////////////////////////////////////
  Future<String?> refreshAccessToken() async {
    try {
      return await ApiClient.refreshAccessToken();
    } catch (e) {
      throw Exception("Failed to refresh access token: $e");
    }
  }
}
