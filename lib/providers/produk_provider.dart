import 'package:flutter/material.dart';
import 'package:pbm_tugas/models/produk_model.dart';
import 'package:pbm_tugas/services/produk_service.dart';

class ProdukProvider extends ChangeNotifier {
  final ProdukService _produkService = ProdukService();

  List<ProdukModel> _products = [];
  bool _isLoading = false;
  String? _errorMessage;
  List<ProdukModel> get products => _products;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchProducts(String token) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      _products = await _produkService.fetchProducts(token);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }
}
