import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:provider/provider.dart';
import 'package:pbm_tugas/providers/auth_provider.dart';
import 'package:pbm_tugas/providers/produk_provider.dart';
import 'package:pbm_tugas/providers/manajemen_produk_provider.dart';
import 'package:pbm_tugas/providers/submit_produk_provider.dart';
import 'package:pbm_tugas/utils/color.dart';
import 'package:pbm_tugas/utils/routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()..loadToken()),
        ChangeNotifierProvider(create: (context) => ProdukProvider()),
        ChangeNotifierProvider(create: (context) => ManajemenProdukProvider()),
        ChangeNotifierProvider(create: (context) => SubmitProdukProvider()),
      ],
      child: MaterialApp(
        title: 'PBM Tugas',
        debugShowCheckedModeBanner: false,
        locale: DevicePreview.locale(context),
        builder: DevicePreview.appBuilder,
        theme: ThemeData(
          scaffoldBackgroundColor: AppColor.mainBackground,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColor.Accent,
          ),
          useMaterial3: true,
        ),
        initialRoute: AppRoutes.login,
        routes: AppRoutes.routes,
      ),
    );
  }
}
