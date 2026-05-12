import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pbm_tugas/providers/auth_provider.dart';
import 'package:pbm_tugas/providers/produk_provider.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/font.dart';
import 'package:pbm_tugas/widgets/kartu_produk.dart';

class FetchProductPage extends StatefulWidget {
  const FetchProductPage({super.key});

  @override
  State<FetchProductPage> createState() => _FetchProductPageState();
}

class _FetchProductPageState extends State<FetchProductPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final token = Provider.of<AuthProvider>(context, listen: false).token;
      Provider.of<ProdukProvider>(context, listen: false).fetchProducts(token);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColor.Accent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Daftar Produk',
          style: AppFont.poppinsBold(
            fontSize: 20,
            color: AppColor.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Consumer<ProdukProvider>(
        builder: (context, produkProvider, _) {
          if (produkProvider.isLoading) {
            return Center(
              child: CircularProgressIndicator(
                color: AppColor.Accent,
              ),
            );
          }
          if (produkProvider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 48, color: AppColor.Accent),
                  const SizedBox(height: 12),
                  Text(
                    produkProvider.errorMessage!,
                    style: AppFont.poppinsMedium(
                      fontSize: 14,
                      color: AppColor.FontKedua,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: () {
                      final token =
                          Provider.of<AuthProvider>(context, listen: false)
                              .token;
                      produkProvider.fetchProducts(token);
                    },
                    child: Text(
                      'Coba Lagi',
                      style: AppFont.poppinsSemiBold(
                        fontSize: 14,
                        color: AppColor.Accent,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
          if (produkProvider.products.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.inventory_2_outlined,
                      size: 48, color: AppColor.grey),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada produk',
                    style: AppFont.poppinsMedium(
                      fontSize: 14,
                      color: AppColor.FontKedua,
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: AppColor.Accent,
            onRefresh: () async {
              final token =
                  Provider.of<AuthProvider>(context, listen: false).token;
              await produkProvider.fetchProducts(token);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: produkProvider.products.length,
              itemBuilder: (context, index) {
                return KartuProduk(produk: produkProvider.products[index]);
              },
            ),
          );
        },
      ),
    );
  }
}
