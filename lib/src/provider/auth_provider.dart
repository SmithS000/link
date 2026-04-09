import 'package:flutter/foundation.dart';
import 'package:link/src/helpers/secure_storage.dart';
import 'package:link/src/models/user_model.dart';
import 'package:link/src/repository/auth_repository.dart';
import 'package:link/src/services/auth_service.dart';
import 'package:link/src/widgets/auth_exception.dart';

class AuthProvider with ChangeNotifier {
  final AuthRepository _authRepository = AuthRepository();

  bool _isLoggedIn = false;
  bool _isLoading = true;
  UserModel? _user;
  bool _isInitialized = false;

  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  bool get isInitialized => _isInitialized;
  UserModel? get user => _user;

  //////////////////////////////////////////////////////////////////////////////
  AuthProvider() {
    checkLogin();
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _authRepository.fetchLogin(email, password);
      _user = user;
      _isLoggedIn = true;
      
    } catch (e) {
      if (user == null) {
        throw AuthException("Incorrect email or password");
      }

      if (user!.password != password && user!.email != email) {
        throw AuthException("Incorrect email or password");
      }
      await logout();
      print("login: $e");

      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

Future<void> checkLogin() async {
   if (_isLoggedIn) return;
  _isLoading = true;
  notifyListeners();

  final secure = SecureStorage();

  try {
    final accessToken = await secure.getAccessToken();
    final refreshToken = await secure.getRefreshToken();
    final user = await secure.getUser();

    // No tokens → logged out
    if (accessToken == null && refreshToken == null) {
      _isLoggedIn = false;
      _user = null;
      return;
    }

    // If access token exists → assume logged in for now
    if (accessToken != null) {
      _isLoggedIn = true;
      _user = user;
      return; 
    }

    // If no access token but refresh exists → refresh
    if (refreshToken != null) {
      final newAccessToken =
          await _authRepository.refreshAccessToken();

      if (newAccessToken != null) {
        await secure.saveToken(newAccessToken, refreshToken);
        _isLoggedIn = true;
        _user = user;
        return;
      }
    }

    // Fallback
    _isLoggedIn = false;
    _user = null;
    await secure.clearToken();

  } catch (e) {
    print("checkLogin error: $e");

    _user = null;
    _isLoggedIn = false;
    await secure.clearToken();
  } finally {
    _isLoading = false;
    _isInitialized = true;
    notifyListeners();
  }
}

  //////////////////////////////////////////////////////////////////////////////
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();
    try {
      await _authRepository.logout();
      _user = null;
      _isLoggedIn = false;
      notifyListeners();
    } catch (e) {
      print("logout: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> register(
    String firstname,
    String lastname,
    String email,
    String password,
    double latitude,
    double longitude,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _authRepository.fetchRegistration(
        firstname,
        lastname,
        email,
        password,
        latitude,
        longitude,
      );

      _user = user;
      _isLoggedIn = true;
      notifyListeners();
    } catch (e) {
      print("register: $e");
      _user = null;
      _isLoggedIn = false;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> googleSignIn(String idToken) async {
    _isLoading = true;
    notifyListeners();

    try {
      final user = await _authRepository.googleSignIn(idToken);

      _user = user;
      _isLoggedIn = true;
      notifyListeners();
    } catch (e) {
      print("googleSignIn: $e");
      _user = null;
      _isLoggedIn = false;
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //forgot password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> forgotPassword(String email) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authRepository.forgetPassword(email);
    } catch (e) {
      print("forgotPassword: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //reset password
  //////////////////////////////////////////////////////////////////////////////
  Future<void> resetPassword(
    String token,
    String newPassword,
    String otp,
  ) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _authRepository.resetPassword(token, newPassword, otp);
    } catch (e) {
      print("resetPassword: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  //////////////////////////////////////////////////////////////////////////////
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    final token = await SecureStorage().getAccessToken();

    if (token != null) {
      _isLoggedIn = true;
    }

    _isInitialized = true;
    _isLoading = false;
    notifyListeners();
  }

  //////////////////////////////////////////////////////////////////////////////
}
