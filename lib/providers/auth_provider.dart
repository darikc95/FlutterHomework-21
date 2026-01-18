import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  String? _userName;
  bool _isHuman = false;

  String? get userName => _userName;
  bool get isHuman => _isHuman;
  bool get isAuthorized => _userName != null && _isHuman;

  void setName(String name) {
    _userName = name.trim().isEmpty ? null : name.trim();
    notifyListeners();
  }

  void setHumanCheck(bool value) {
    _isHuman = value;
    notifyListeners();
  }

  void logout() {
    _userName = null;
    _isHuman = false;
    notifyListeners();
  }
}
