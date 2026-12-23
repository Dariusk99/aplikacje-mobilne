import 'package:aplikacje_mobilne/features/auth/model/user.dart';
import 'package:aplikacje_mobilne/features/auth/service/auth_service.dart';
import 'package:flutter/cupertino.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AuthViewModel(this._authService);

  Future<int> signUp(User user) async {
    _isLoading = true;
    notifyListeners();

    try {
      return await _authService.register(user);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}