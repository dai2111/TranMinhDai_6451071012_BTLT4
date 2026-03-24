import 'package:flutter/material.dart';
import '../view/booking_screen.dart';

class MyAppCau4 extends StatelessWidget {
  const MyAppCau4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đặt Lịch Hẹn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1A2E3B)),
        useMaterial3: true,
      ),
      home: const BookingScreen(),
    );
  }
}