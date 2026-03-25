// providers/profile_provider.dart
import 'package:flutter/material.dart';
import 'package:link/src/models/user_model.dart';
import 'package:link/src/repository/user_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  UserModel? profile;
  bool loading = false;

  //////////////////////////////////////////////////////////////////////////////
  ProfileProvider() {
    loadProfile();
  }

  /// Load user profile
  //////////////////////////////////////////////////////////////////////////////
  Future<void> loadProfile() async {
    try {
      loading = true;
      notifyListeners();

      profile = await _repository.fetchProfile();
    } catch (e) {
      print("Load profile error: $e");
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Update user profile
  Future<void> updateProfile({
    required String firstname,
    required String lastname,
    required int phone,
    required String profileUrl,
    required String bio,
  }) async {
    try {
      loading = true;
      notifyListeners();

      profile = await _repository.updateProfile(
        firstname: firstname,
        lastname: lastname,
        phone: phone,
        profileUrl: profileUrl,
        bio: bio,
      );
    } catch (e) {
      print("Update profile error: $e");
      rethrow;
    } finally {
      loading = false;
      notifyListeners();
    }
  }
}
