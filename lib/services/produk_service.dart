import 'dart:convert';
// import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:pbm_tugas/configs/config.dart';
import 'package:pbm_tugas/models/produk_model.dart';

class ProdukService {
  
  Future<List<ProdukModel>> fetchProducts(String token) async {
    final url = Uri.https(ApiConfig.baseUrl, ApiConfig.productsEndpoint);

    // debugPrint('___________FETCH_PRODUCTS___________');
    // debugPrint('Token being sent: "$token"');
    // debugPrint('Token length: ${token.length}');

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    // debugPrint('Fetch status: ${response.statusCode}');
    // debugPrint('Fetch body: ${response.body}');

    if (response.statusCode == 200) {
      final Map<String, dynamic> responseData = jsonDecode(response.body);
      final List<dynamic> productList = responseData['data']['products']; 
      return productList.map((item) => ProdukModel.fromJson(item)).toList();
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Gagal mengambil data produk');
    }
  }

  Future<Map<String, dynamic>> postProduct({
    required String token,
    required String name,
    required int price,
    required String description,
  }) async {
    final url = Uri.https(ApiConfig.baseUrl, ApiConfig.productsEndpoint);

    // debugPrint('___________POST_PRODUCT___________');
    // debugPrint('Token being sent: "$token"');
    // debugPrint('Token length: ${token.length}');
    // debugPrint('Payload: name=$name, price=$price, description=$description');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({
        'name': name,
        'price': price,
        'description': description,
      }),
    );

    // debugPrint('Post status: ${response.statusCode}');
    // debugPrint('Post body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['message'] ?? 'Gagal menyimpan produk');
    }
  }
}
