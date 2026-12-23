import 'package:shared_preferences/shared_preferences.dart';

class SessionService {
  static const String _userIdKey = 'userId';

  final SharedPreferencesAsync _preferences =
  SharedPreferencesAsync();

  Future<void> saveSession(int userId) async {
    await _preferences.setInt(_userIdKey, userId);
  }

  Future<int?> getUserId() async {
    return _preferences.getInt(_userIdKey);
  }

  Future<bool> isLoggedIn() async {
    return await getUserId() != null;
  }

  Future<void> clearSession() async {
    await _preferences.remove(_userIdKey);
  }
}