import '../services/auth_service.dart';

class AuthViewModel {
  final AuthService _authService = AuthService();

  String? error;

  Future<bool> login(String email, String password) async {
    try {
      await _authService.login(email, password);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      await _authService.register(email, password);
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
  }
}