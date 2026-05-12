import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pbm_tugas/providers/auth_provider.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/font.dart';
import 'package:pbm_tugas/utils/routes.dart';
import 'package:pbm_tugas/widgets/tombol.dart';
import 'package:pbm_tugas/widgets/kolom_teks.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (!formKey.currentState!.validate()) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();
    final success = await authProvider.login(username, password);

    if (success && mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.home);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authProvider.errorMessage ?? 'Login gagal'),
          backgroundColor: AppColor.Accent,
        ),
      );
    }
  }

  @override
Widget build(BuildContext context) {
  final double screenHeight = MediaQuery.of(context).size.height;

  return Scaffold(
    
    backgroundColor: AppColor.Accent, 
    body: SingleChildScrollView(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 100, 
              bottom: 60,
              left: 30,
              right: 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Login',
                  style: AppFont.poppinsBold(
                    fontSize: 32,
                    color: AppColor.white),
                ),
                const SizedBox(height: 6),
                Text('Singkat Padat Silahkan Login',
                  style: AppFont.poppinsRegular(
                    fontSize: 14,
                    color: AppColor.white,
                  ),),
                ],
              ),
          ),
          Container(
            width: double.infinity,
            constraints: BoxConstraints(minHeight: screenHeight - 200),
            decoration: BoxDecoration(
              color: AppColor.mainBackground, 
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(70), 
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 50),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  KolomTeks(
                    label: 'Username',
                    hintText: 'Username',
                    controller: usernameController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Username tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),   
                  KolomTeks(
                    label: 'Password',
                    hintText: 'Password',
                    controller: passwordController,
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Password tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),
                  Consumer<AuthProvider>(
                    builder: (context, auth, _) {
                      return Tombol(
                        text: 'Log In',
                        isLoading: auth.isLoading,
                        onPressed: _handleLogin,
                      );
                    },
                  ),
                  const SizedBox(height: 100), 
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );}
}
