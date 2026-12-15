import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._service);

  final AuthService _service;

  AppUser? _user;
  bool _isLoading = false;
  String? _error;

  AppUser? get user => _user;
  bool get isLoggedIn => _user != null;
  bool get isGuest => _user == null;
  bool get isAdmin => _user?.isAdmin ?? false;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> login({required String email, required String password}) {
    return _run(() async {
      _user = await _service.login(email: email, password: password);
    });
  }

  Future<bool> register({
    required String username,
    required String email,
    required String password,
  }) {
    return _run(() async {
      _user = await _service.register(
        username: username,
        email: email,
        password: password,
      );
    });
  }

  Future<bool> sendPasswordReset(String email) {
    return _run(() => _service.sendPasswordReset(email));
  }

  void continueAsGuest() {
    _user = null;
    notifyListeners();
  }

  Future<void> logout() async {
    await _service.logout();
    _user = null;
    notifyListeners();
  }

  // Zajednicka logika: loading, hvatanje gresaka, javljanje ekranu
  Future<bool> _run(Future<void> Function() action) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      await action();
      return true;
    } on AuthException catch (e) {
      _error = e.message;
      return false;
    } catch (_) {
      _error = 'Došlo je do greške. Pokušaj ponovo.';
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}