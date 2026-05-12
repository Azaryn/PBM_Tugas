import 'package:flutter/material.dart';
import 'package:pbm_tugas/services/submit_service.dart';

class SubmitProdukProvider extends ChangeNotifier {
  final SubmitService _submitService = SubmitService();

  bool _isLoading = false;
  String? _errorMessage;
  String? _successMessage;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String? get successMessage => _successMessage;

  Future<bool> submitProduct({
    required String token,
    required String namaProduk,
    required int harga,
    required String deskripsi,
    required String githubUrl,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    _successMessage = null;
    notifyListeners();
    try {
      await _submitService.submitProduct(
        token: token,
        namaProduk: namaProduk,
        harga: harga,
        deskripsi: deskripsi,
        githubUrl: githubUrl,
      );
      _successMessage = 'Produk berhasil disubmit!';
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
