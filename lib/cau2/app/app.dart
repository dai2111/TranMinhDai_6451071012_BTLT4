import 'package:flutter/material.dart';
import '../view/profile_form_screen.dart';

class MyAppCau2 extends StatelessWidget {
  const MyAppCau2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Thông Tin Cá Nhân',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A2E3B)),
        useMaterial3: true,
      ),
      home: const ProfileFormScreen(),
    );
  }
}