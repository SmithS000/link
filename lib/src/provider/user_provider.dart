// providers/profile_provider.dart
import 'package:flutter/material.dart';
import 'package:link/src/models/user_model.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:link/src/repository/user_repository.dart';

class ProfileProvider extends ChangeNotifier {
  final UserRepository _repository = UserRepository();

  UserModel? _profile;
  bool _isLoading = false;

  bool get isloading => _isLoading;
  UserModel? get userProfile => _profile;

  //////////////////////////////////////////////////////////////////////////////
  ProfileProvider() {
    loadProfile();
  }

  /// Load user profile
  //////////////////////////////////////////////////////////////////////////////
  Future<void> loadProfile() async {
    try {
      _isLoading = true;
      notifyListeners();

      _profile = await _repository.fetchProfile();
    } catch (e) {
      print("Load profile error: $e");
    } finally {
      _isLoading = false;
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
      _isLoading = true;
      notifyListeners();

      _profile = await _repository.updateProfile(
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
      _isLoading = false;
      notifyListeners();
    }
  }

  // ---------------- IMAGE PICK ----------------
  final ImagePicker _picker = ImagePicker();

  Future<void> pickProfileImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    if (picked == null) return;

    final cropped = await ImageCropper().cropImage(
      sourcePath: picked.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
    );

    if (cropped != null) {
      _profile!.profileImageUrl = cropped.path;
      notifyListeners();
    }
  }

 

  // ---------------- SAVE PROFILE ----------------
  Future<void> saveProfile() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // API call placeholder

    _isLoading = false;
    notifyListeners();
  }
}
