import 'package:flutter/material.dart';
import '../view/survey_screen.dart';

class MyAppCau3 extends StatelessWidget {
  const MyAppCau3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2196F3)),
        useMaterial3: true,
      ),
      home: const SurveyScreen(),
    );
  }
}