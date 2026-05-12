import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pbm_tugas/providers/auth_provider.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/font.dart';
import 'package:pbm_tugas/utils/routes.dart';
import 'package:pbm_tugas/widgets/tombol.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final userName = authProvider.userName;

    return Scaffold(
      backgroundColor: AppColor.mainBackground,
      appBar: AppBar(
        backgroundColor: AppColor.Accent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () async {
            await authProvider.logout();
            if (context.mounted) {
              Navigator.pushReplacementNamed(context, AppRoutes.login);
            }
          },
        ),
        title:Text('Hello, ${userName.split(' ').first}',
                style: AppFont.poppinsBold(
                  fontSize: 20,
                  color: AppColor.white,
                ),
              ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Tombol(
              text: 'Simpan',
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.manajemen);
              },
            ),
            const SizedBox(height: 20),
            Tombol(
              text: 'Fetch',
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.fetchProduct);
              },
            ),
            const SizedBox(height: 20),
            Tombol(
              text: 'Submit',
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.submitProduk);
              },
            ),
          ],
        ),
      ),
    );
  }
}
