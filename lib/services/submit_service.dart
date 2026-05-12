import 'dart:convert';
// import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:pbm_tugas/configs/config.dart';

class SubmitService {
  /// Submit final product with GitHub URL
  Future<Map<String, dynamic>> submitProduct({
    required String token,
    required String namaProduk,
    required int harga,
    required String deskripsi,
    required String githubUrl,
  }) async {
    final url = Uri.https(ApiConfig.baseUrl, ApiConfig.submitEndpoint);

    // debugPrint('Token being sent: "$token"');
    // debugPrint('Token length: ${token.length}');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'name': namaProduk,
        'price': harga,
        'description': deskripsi,
        'github_url': githubUrl,
      }),
    );

    // debugPrint('Submit status: ${response.statusCode}');
    // debugPrint('Submit body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Gagal submit produk');
    }
  }
}
