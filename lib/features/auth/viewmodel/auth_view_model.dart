import 'package:aplikacje_mobilne/features/auth/model/user.dart';
import 'package:aplikacje_mobilne/features/auth/service/auth_service.dart';
import 'package:aplikacje_mobilne/features/auth/service/session_service.dart';
import 'package:flutter/cupertino.dart';

class AuthViewModel extends ChangeNotifier {
  final AuthService _authService;
  final SessionService _sessionService;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  AuthViewModel(this._authService, this._sessionService);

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

  Future<User?> signIn(String login, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      return await _authService.authenticate(login, password);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}