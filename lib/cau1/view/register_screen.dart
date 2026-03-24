import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widget/custom_text_form_field.dart';
import '../widget/submit_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  bool _isFormValid = false;

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_checkFormValid);
    _emailController.addListener(_checkFormValid);
    _passwordController.addListener(_checkFormValid);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _checkFormValid() {
    final nameValid =
        Validators.validateFullName(_nameController.text) == null;
    final emailValid = Validators.validateEmail(_emailController.text) == null;
    final passwordValid =
        Validators.validatePassword(_passwordController.text) == null;

    setState(() {
      _isFormValid = nameValid && emailValid && passwordValid && _agreedToTerms;
    });
  }

  void _onCheckboxChanged(bool? value) {
    setState(() {
      _agreedToTerms = value ?? false;
    });
    _checkFormValid();
  }

  void _onSubmit() {
    if (_formKey.currentState!.validate() && _agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Đăng ký thành công!'),
          backgroundColor: Color(0xFF4A6741),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: const Color(0xFF4A6741),
            padding: const EdgeInsets.only(top: 50, bottom: 20),
            child: const Center(
              child: Text(
                'Đăng Ký Tài Khoản',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          // Body
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar + Login link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          children: [
                            Icon(Icons.account_circle,
                                size: 64, color: Colors.grey),
                            SizedBox(height: 4),
                            Text('MSSV:6451071012',
                                style: TextStyle(
                                    fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text('Đã có tài khoản?',
                                style: TextStyle(fontSize: 12)),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text(
                                'Đăng nhập',
                                style: TextStyle(
                                  color: Color(0xFF4A6741),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Họ và tên
                    CustomTextFormField(
                      label: 'Họ và tên',
                      hintText: 'Nguyen Van A',
                      controller: _nameController,
                      validator: Validators.validateFullName,
                      suffixIcon: _nameController.text.isNotEmpty &&
                          Validators.validateFullName(
                              _nameController.text) ==
                              null
                          ? const Icon(Icons.check, color: Color(0xFF4A6741))
                          : const Icon(Icons.star,
                          color: Colors.red, size: 8),
                    ),

                    const SizedBox(height: 16),

                    // Email
                    CustomTextFormField(
                      label: 'Email',
                      hintText: 'example@domain.com',
                      controller: _emailController,
                      validator: Validators.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                      suffixIcon: _emailController.text.isNotEmpty &&
                          Validators.validateEmail(_emailController.text) ==
                              null
                          ? const Icon(Icons.check, color: Color(0xFF4A6741))
                          : const Icon(Icons.star,
                          color: Colors.red, size: 8),
                    ),

                    const SizedBox(height: 16),

                    // Mật khẩu
                    CustomTextFormField(
                      label: 'Mật khẩu',
                      hintText: '••••••••',
                      controller: _passwordController,
                      validator: Validators.validatePassword,
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Checkbox điều khoản
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Checkbox(
                          value: _agreedToTerms,
                          onChanged: _onCheckboxChanged,
                          activeColor: const Color(0xFF4A6741),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        const Expanded(
                          child: Text(
                            'Tôi đồng ý với các Điều khoản & Chính sách',
                            style: TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Nút đăng ký
                    SubmitButton(
                      isEnabled: _isFormValid,
                      onPressed: _onSubmit,
                      label: 'Đăng Ký',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}