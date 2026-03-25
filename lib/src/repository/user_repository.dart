// repositories/user_repository.dart
import 'package:link/src/helpers/secure_storage.dart';
import 'package:link/src/models/user_model.dart';
import 'package:link/src/services/user_service.dart';

class UserRepository {
  final UserService _service = UserService();

  /// Fetch user profile
  Future<UserModel> fetchProfile() async {
    try {
      final user = await _service.fetchProfile();
      await SecureStorage().saveUser(user);
            
      print("UserRepository get profile: ${user.toJSON()}");
      return user;

    } catch (e) {
      print("UserRepository fetchProfile error: $e");
      rethrow;
    }
  }

  /// Update user profile
  Future<UserModel> updateProfile({
    required String firstname,
    required String lastname,
    required int phone,
    required String profileUrl,
    required String bio,
  }) async {
    try {
      // Call service to update profile
      final updatedUser = await _service.updateUserProfile(
        firstname: firstname,
        lastname: lastname,
        phone: phone,
        profileUrl: profileUrl,
        bio: bio,
      );

      // Save updated profile locally
      await SecureStorage().saveUser(updatedUser);

      print("UserRepository updated profile: ${updatedUser.toJSON()}");
      return updatedUser;
    } catch (e) {
      print("UserRepository updateProfile error: $e");
      rethrow;
    }
  }
}