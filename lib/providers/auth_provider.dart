import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:pbm_tugas/models/user_model.dart';
import 'package:pbm_tugas/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;
  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isLoggedIn => _user != null && _user!.token != null;
  String get token => _user?.token ?? '';
  String get userName => _user?.name ?? 'User';

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _user = await _authService.login(username, password);
      if (_user?.token != null) {
        await _storage.write(key: 'token', value: _user!.token);
        await _storage.write(key: 'userName', value: _user!.name ?? '');
        await _storage.write(key: 'nim', value: _user!.nim ?? username);
      }
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  
  Future<void> loadToken() async {
    final token = await _storage.read(key: 'token');
    final name = await _storage.read(key: 'userName');
    final nim = await _storage.read(key: 'nim');
    if (token != null) {
      _user = UserModel(
        token: token,
        name: name,
        nim: nim,
      );
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await _storage.deleteAll();
    _user = null;
    _errorMessage = null;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
