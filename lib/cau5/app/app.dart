import 'package:flutter/material.dart';
import '../view/upload_screen.dart';

class MyAppCau5 extends StatelessWidget {
  const MyAppCau5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Upload Hồ Sơ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A3A4A)),
        useMaterial3: true,
      ),
      home: const UploadScreen(),
    );
  }
}