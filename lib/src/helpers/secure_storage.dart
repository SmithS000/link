import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:link/src/models/user_model.dart';

class SecureStorage {
  final secureStorage = const FlutterSecureStorage();
  final String tokenkey = "my_token_key";
  final String refreshTokenKey = "my_refresh_token_key";
  final String _userKey = "my_User_Key";

  Future<void> saveToken(String accesstoken, String refreshToken) async {
    await secureStorage.write(key: tokenkey, value: accesstoken);
    await secureStorage.write(key: refreshTokenKey, value: refreshToken);
  }
  Future<void> saveAccessToken(String accesstoken) async {
    await secureStorage.write(key: tokenkey, value: accesstoken);
  }

  Future<String?> getAccessToken() async {
    return await secureStorage.read(key: tokenkey);
  }

  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: refreshTokenKey);
  }

  Future<void> clearToken() async {
    await secureStorage.deleteAll();
  }

  Future<void> saveUser(UserModel user) async {
    await secureStorage.write(key: _userKey, value: jsonEncode(user.toJSON()));
  }

  Future<UserModel?> getUser() async {
    final data = await secureStorage.read(key: _userKey);

    if (data != null) {
      return UserModel.fromJSON(jsonDecode(data));
    }
    return null;
  }
}
