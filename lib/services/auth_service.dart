import '../models/user.dart';

class AuthService {
  Future<User?> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    if (email.isNotEmpty && password.isNotEmpty) {
      return User(
        id: '1',
        name: 'John Doe',
        email: email,
        role: 'student',
      );
    }
    return null;
  }

  Future<User?> register(String name, String email, String password, String role) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));
    return User(
      id: '2',
      name: name,
      email: email,
      role: role,
    );
  }
}
