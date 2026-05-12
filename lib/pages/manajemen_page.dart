import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pbm_tugas/providers/auth_provider.dart';
import 'package:pbm_tugas/providers/manajemen_produk_provider.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/font.dart';
import 'package:pbm_tugas/widgets/tombol.dart';
import 'package:pbm_tugas/widgets/kolom_teks.dart';

class ManajemenPage extends StatefulWidget {
  const ManajemenPage({super.key});

  @override
  State<ManajemenPage> createState() => _ManajemenPageState();
}

class _ManajemenPageState extends State<ManajemenPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    final token = Provider.of<AuthProvider>(context, listen: false).token;
    final provider =
        Provider.of<ManajemenProdukProvider>(context, listen: false);

    final success = await provider.postDraftProduct(
      token: token,
      namaProduk: _nameController.text.trim(),
      harga: int.parse(_priceController.text.trim()),
      deskripsi: _descriptionController.text.trim(),
    );
    if (mounted) {
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.successMessage ?? 'Produk berhasil disimpan!'),
            backgroundColor: Colors.green,
          ),
        );
        _nameController.clear();
        _priceController.clear();
        _descriptionController.clear();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage ?? 'Gagal menyimpan produk'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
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
        title: Text('Simpan Produk',
          style: AppFont.poppinsBold(
            fontSize: 20,
            color: AppColor.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KolomTeks(
                  label: 'Name',
                  hintText: 'nama produk',
                  controller: _nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Nama produk tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                KolomTeks(
                  label: 'Price',
                  hintText: 'harga',
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Harga tidak boleh kosong';
                    }
                    if (int.tryParse(value) == null) {
                      return 'Harga harus berupa angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                KolomTeks(
                  label: 'Description',
                  hintText: 'deskripsi produk',
                  controller: _descriptionController,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Deskripsi tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 32),
                Consumer<ManajemenProdukProvider>(
                  builder: (context, provider, _) {
                    return Tombol(
                      text: 'Simpan',
                      isLoading: provider.isLoading,
                      onPressed: _handleSave,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
