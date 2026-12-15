import 'package:uuid/uuid.dart';
import '../models/app_user.dart';
import 'mock_data.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

abstract class AuthService {
  Future<AppUser> login({required String email, required String password});
  Future<AppUser> register({
    required String username,
    required String email,
    required String password,
  });
  Future<void> logout();
  Future<void> sendPasswordReset(String email);
}

class MockAuthService implements AuthService {
  
  final Map<String, String> _passwords = {
    'marko@test.com': '123456',
    'admin@test.com': 'admin123',
  };

  final Map<String, AppUser> _users = {
    'marko@test.com': MockData.demoUser,
    'admin@test.com': MockData.demoAdmin,
  };

  @override
  Future<AppUser> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 600));
    final key = email.trim().toLowerCase();
    final user = _users[key];
    if (user == null || _passwords[key] != password) {
      throw AuthException('Pogrešan email ili lozinka');
    }
    return user;
  }

  @override
  Future<AppUser> register({
    required String username,
    required String email,
    required String password,
  }) async {
      await Future.delayed(const Duration(milliseconds: 600));
      final key = email.trim().toLowerCase();
      if (_users.containsKey(key)) {
        throw AuthException('Nalog sa ovim emailom već postoji');
    }
    final user = AppUser(
      id: Uuid().v4(),
      username: username.trim(),
      email: key,
    );
    _users[key] = user;
    _passwords[key] = password;
    return user;
  }

  @override
  Future<void> logout() async {}

  @override
  Future<void> sendPasswordReset(String email) async {
    await Future.delayed(const Duration(milliseconds: 400));
  }
}