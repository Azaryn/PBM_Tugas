import 'dart:convert';
// import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:pbm_tugas/configs/config.dart';
import 'package:pbm_tugas/models/user_model.dart';

class AuthService {
  Future<UserModel> login(String username, String password) async {
    final url = Uri.https(ApiConfig.baseUrl, ApiConfig.loginEndpoint);
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'password': password,
      }),
    );

    // debugPrint('___________LOGIN_RESPONSE___________');
    // debugPrint('Status: ${response.statusCode}');
    // debugPrint('Body: ${response.body}');

    if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final String? token = data['data']['token']; 
        final Map<String, dynamic> userData = data['data']['user'];
        userData['token'] = token; 
        // debugPrint('Parsed token: $token');
        return UserModel.fromJson(userData);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Login gagal');
    }
  }
}
