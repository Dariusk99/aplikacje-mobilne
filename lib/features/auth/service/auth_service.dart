import 'package:aplikacje_mobilne/features/auth/model/user.dart';
import 'package:aplikacje_mobilne/features/auth/repository/user_repository.dart';

class AuthService {
  final UserRepository _userRepository;

  const AuthService(this._userRepository);

  Future<int> register(User user) async {
    if (await _userRepository.existsByEmail(user.email)) {
      throw Exception('Email already exists');
    }
    if (await _userRepository.existsByUsername(user.username)) {
      throw Exception('Username already exists');
    }

    return _userRepository.save(user);
  }

  Future<User?> authenticate(String login, String password) async {
    return _userRepository.findByLoginAndPassword(
      login,
      password,
    );
  }
}