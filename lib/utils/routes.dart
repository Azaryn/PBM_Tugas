import 'package:flutter/material.dart';
import 'package:pbm_tugas/pages/login_page.dart';
import 'package:pbm_tugas/pages/home_page.dart';
import 'package:pbm_tugas/pages/fetch_product_page.dart';
import 'package:pbm_tugas/pages/manajemen_page.dart';
import 'package:pbm_tugas/pages/submit_produk_page.dart';

class AppRoutes {
  static const String login = '/login';
  static const String home = '/home';
  static const String fetchProduct = '/fetch-product';
  static const String manajemen = '/manajemen';
  static const String submitProduk = '/submit-produk';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginPage(),
    home: (context) => const HomePage(),
    fetchProduct: (context) => const FetchProductPage(),
    manajemen: (context) => const ManajemenPage(),
    submitProduk: (context) => const SubmitProdukPage(),
  };
}
