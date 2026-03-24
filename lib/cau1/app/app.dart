import 'package:flutter/material.dart';
import '../view/register_screen.dart';

class MyAppCau1 extends StatelessWidget {
  const MyAppCau1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đăng Ký Tài Khoản',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4A6741)),
        useMaterial3: true,
      ),
      home: const RegisterScreen(),
    );
  }
}