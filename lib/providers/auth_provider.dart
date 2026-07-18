import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  UserModel? _currentUser;
  bool _isLoading = false;
  bool _isCheckingLogin = true;
  String? _errorMessage;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isCheckingLogin => _isCheckingLogin;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _currentUser != null;

  Future<void> tryAutoLogin() async {
    _isCheckingLogin = true;
    notifyListeners();

    try {
      _currentUser = await _authService.getCurrentUser();
    } catch (e) {
      _currentUser = null;
      _errorMessage = _getErrorMessage(e);
    } finally {
      _isCheckingLogin = false;
      notifyListeners();
    }
  }

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String state,
    required String city,
  }) async {
    _startLoading();

    try {
      _currentUser = await _authService.signUp(
        name: name,
        email: email,
        phone: phone,
        password: password,
        state: state,
        city: city,
      );

      return _currentUser != null;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      return false;
    } finally {
      _stopLoading();
    }
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    _startLoading();

    try {
      _currentUser = await _authService.login(
        email: email,
        password: password,
      );

      if (_currentUser == null) {
        _errorMessage = 'User profile was not found.';
        return false;
      }

      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
      return false;
    } finally {
      _stopLoading();
    }
  }

  Future<void> logout() async {
    _startLoading();

    try {
      await _authService.logout();
      _currentUser = null;
    } catch (e) {
      _errorMessage = _getErrorMessage(e);
    } finally {
      _stopLoading();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void _startLoading() {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
  }

  void _stopLoading() {
    _isLoading = false;
    notifyListeners();
  }

  String _getErrorMessage(Object error) {
    debugPrint('Authentication error: $error');

    if (error is FirebaseAuthException) {
      switch (error.code) {
        case 'email-already-in-use':
          return 'This email is already registered.';

        case 'invalid-email':
          return 'Please enter a valid email address.';

        case 'weak-password':
          return 'Password must contain at least 6 characters.';

        case 'user-not-found':
          return 'No account was found for this email.';

        case 'wrong-password':
        case 'invalid-credential':
          return 'Incorrect email or password.';

        case 'network-request-failed':
          return 'Please check your internet connection.';

        default:
          return error.message ?? 'Authentication failed.';
      }
    }

    if (error is FirebaseException) {
      switch (error.code) {
        case 'permission-denied':
          return 'Firestore permission denied. Check your security rules.';

        case 'unavailable':
          return 'Firebase service is temporarily unavailable.';

        default:
          return error.message ?? 'Firebase operation failed.';
      }
    }

    return error.toString();
  }
}