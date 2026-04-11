/// auth_service.dart
class AuthService {
  AuthService._();

  static final AuthService _instance = AuthService._();

  factory AuthService() => _instance;

  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  void login(String username, String password) {
    // 模拟登录逻辑
    if (username == 'user' && password == 'password') {
      _isLoggedIn = true;
    }
  }

  void logout() {
    _isLoggedIn = false;
  }
}
