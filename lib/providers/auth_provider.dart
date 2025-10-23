import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _userPhone;
  String? _userName;
  
  bool get isLoggedIn => _isLoggedIn;
  String? get userPhone => _userPhone;
  String? get userName => _userName;
  
  void login(String phone, String password) {
    // Simulación de login
    _isLoggedIn = true;
    _userPhone = phone;
    _userName = 'Usuario';
    notifyListeners();
  }
  
  void loginWithGoogle() {
    // Simulación de login con Google
    _isLoggedIn = true;
    _userPhone = '77123456';
    _userName = 'Usuario Google';
    notifyListeners();
  }
  
  void loginWithApple() {
    // Simulación de login con Apple
    _isLoggedIn = true;
    _userPhone = '77123456';
    _userName = 'Usuario Apple';
    notifyListeners();
  }
  
  void signup(String name, String phone, String password) {
    // Simulación de registro
    _isLoggedIn = true;
    _userPhone = phone;
    _userName = name;
    notifyListeners();
  }
  
  void logout() {
    _isLoggedIn = false;
    _userPhone = null;
    _userName = null;
    notifyListeners();
  }
  
  void verifyPhone(String phone) {
    _userPhone = phone;
    notifyListeners();
  }
  
  void verifyOTP(String otp) {
    // Simulación de verificación OTP
    _isLoggedIn = true;
    notifyListeners();
  }
}
