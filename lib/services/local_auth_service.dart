import 'package:shared_preferences/shared_preferences.dart';

class LocalAuthService {
  Future<String?> register({
    required String email,
    required String password,
  }) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      return 'Please enter email and password';
    }

    if (password.length < 6) {
      return 'Password must be at least 6 characters';
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registered_email', email.trim());
    await prefs.setString('registered_password', password);
    return null;
  }

  Future<String?> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('registered_email');
    final savedPassword = prefs.getString('registered_password');

    if (savedEmail == null || savedPassword == null) {
      return 'No account found. Please create an account first.';
    }

    if (email.trim() != savedEmail || password != savedPassword) {
      return 'Wrong email or password';
    }

    return null;
  }
}
