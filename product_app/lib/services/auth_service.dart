import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_user.dart';

class AuthService {
  final String baseUrl = 'https://dummyjson.com/auth';

  Future<AuthUser> login({
    required String username,
    required String password,
  }) async {
    final isSamuelTestUser = username == 'samuel' && password == '123456';
    final apiUsername = isSamuelTestUser ? 'emilys' : username;
    final apiPassword = isSamuelTestUser ? 'emilyspass' : password;

    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'username': apiUsername,
        'password': apiPassword,
        'expiresInMins': 30,
      }),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      final user = AuthUser.fromJson(data);
      if (isSamuelTestUser) {
        return user.copyWith(
          username: 'samuel',
          email: 'samuel@email.com',
          firstName: 'Samuel',
          lastName: '',
        );
      }
      return user;
    } else {
      throw Exception('Usuário ou senha inválidos');
    }
  }

  Future<Map<String, dynamic>> getCurrentUser(String accessToken) async {
    final response = await http.get(
      Uri.parse('$baseUrl/me'),
      headers: {
        'Authorization': 'Bearer $accessToken',
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Token inválido ou expirado');
    }
  }
}
