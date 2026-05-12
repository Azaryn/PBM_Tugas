import 'package:flutter/material.dart';
import 'package:pbm_tugas/services/produk_service.dart';

class ManajemenProdukProvider extends ChangeNotifier {
  final ProdukService _produkService = ProdukService();
  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  Future<bool> postDraftProduct({
    required String token,
    required String namaProduk,
    required int harga,
    required String deskripsi,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
    try {
      await _produkService.postProduct(
        token: token,
        name: namaProduk,
        price: harga,
        description: deskripsi,
      );
      _successMessage = 'Produk berhasil disimpan!';
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearMessages() {
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
  }
}
