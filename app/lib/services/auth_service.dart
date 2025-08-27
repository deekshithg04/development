import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class AuthService {
  static const String baseUrl = 'http://localhost:3000';

  // Login method
  static Future<UserModel?> signIn({
    required String emailOrUsername,
    required String password,
  }) async {
    try {
      final url = Uri.parse('$baseUrl/login');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'emailOrUsername': emailOrUsername,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        return UserModel(
          id: data['_id'] ?? data['id'],
          name: data['name'],
          email: data['email'],
          role: data['role'].toString().toLowerCase() == 'student'
              ? UserRole.student
              : data['role'].toString().toLowerCase() == 'faculty'
                  ? UserRole.faculty
                  : UserRole.admin,
          mobile: data['mobile'],
        );
      } else {
        // Invalid credentials
        return null;
      }
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }

  // Logout method
  static Future<void> signOut() async {
    // For now, just simulate logout
    await Future.delayed(const Duration(milliseconds: 300));
  }
}