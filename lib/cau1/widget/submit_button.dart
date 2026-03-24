import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback? onPressed;
  final String label;

  const SubmitButton({
    super.key,
    required this.isEnabled,
    required this.onPressed,
    this.label = 'Đăng Ký',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          backgroundColor:
          isEnabled ? const Color(0xFFE8A857) : Colors.grey.shade300,
          foregroundColor: isEnabled ? Colors.white : Colors.grey,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          elevation: isEnabled ? 2 : 0,
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}