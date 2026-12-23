import 'package:aplikacje_mobilne/features/auth/model/user.dart';
import 'package:aplikacje_mobilne/features/db/database.dart';

class UserRepository {
  final AppDatabase _appDatabase;

  const UserRepository(this._appDatabase);

  Future<int> save(User user) async {
    final db = await _appDatabase.database;
    
    return db.insert(
      'users',
      {
        'username': user.username,
        'email': user.email,
        'password': user.password
      }
    );
  }

  Future<bool> existsByEmail(String email) async {
    final database = await _appDatabase.database;

    final result = await database.query(
      'users',
      columns: ['id'],
      where: 'email = ?',
      whereArgs: [email],
      limit: 1,
    );

    return result.isNotEmpty;
  }

  Future<bool> existsByUsername(String username) async {
    final database = await _appDatabase.database;

    final result = await database.query(
      'users',
      columns: ['id'],
      where: 'username = ?',
      whereArgs: [username],
      limit: 1,
    );

    return result.isNotEmpty;
  }

  Future<User?> findByLoginAndPassword(String login, String password) async {
    final database = await _appDatabase.database;

    final result = await database.query(
      'users',
      where: '(username = ? OR email = ?) AND password = ?',
      whereArgs: [login, login, password],
      limit: 1,
    );

    if (result.isEmpty) return null;

    final row = result.first;

    return User(
      id: row['id'] as int,
      username: row['username'] as String,
      email: row['email'] as String,
      password: row['password'] as String,
    );
  }
}