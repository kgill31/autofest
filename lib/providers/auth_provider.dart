import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier{
  final AuthService _authService = AuthService();  //creates one object of AuthService
  UserModel? _currentUser;  //UserModel? _currentUser;

  bool _isLoading = false;
  String? _errorMessage;
  UserModel? get currentUser => _currentUser;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  bool get isLoggedIn => _currentUser != null;

  Future<bool> signup({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String state,
    required String city,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try{
      _currentUser = await _authService.signUp(
        name: name,
        email : email,
        phone: phone,
        password : password,
        state : state,
        city : city,
      );
      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e){
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login({
    required String email,
    required String password,
})async{
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try{
      _currentUser = await _authService.login(
        email,
        password,
      );
      _isLoading = false;
      notifyListeners();
      return _currentUser != null;
    } catch(e){
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout()async{
   await FirebaseAuth.instance.signOut();
    _currentUser = null;
    notifyListeners();
  }

  Future<void> tryAutoLogin() async {
    _currentUser = await _authService.getCurrentUser();
    notifyListeners();
  }
}