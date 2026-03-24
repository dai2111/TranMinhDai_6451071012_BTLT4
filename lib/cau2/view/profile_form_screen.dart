import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/validators.dart';
import '../widget/section_label.dart';
import '../widget/income_slider.dart';

class ProfileFormScreen extends StatefulWidget {
  const ProfileFormScreen({super.key});

  @override
  State<ProfileFormScreen> createState() => _ProfileFormScreenState();
}

class _ProfileFormScreenState extends State<ProfileFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _ageController = TextEditingController();

  String? _selectedGender = 'Nam';
  String _maritalStatus = 'Kết hôn';
  double _incomeLevel = 15;

  final List<String> _genderOptions = ['Nam', 'Nữ', 'Khác'];
  final List<String> _maritalOptions = ['Độc thân', 'Kết hôn', 'Ly hôn'];

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _onSave() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Đã lưu: ${_nameController.text}, '
                '${_ageController.text} tuổi, '
                '$_selectedGender, '
                '$_maritalStatus, '
                '${_incomeLevel.toStringAsFixed(0)} tr VND',
          ),
          backgroundColor: const Color(0xFF1A2E3B),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A2E3B),
        foregroundColor: Colors.white,
        title: const Text(
          'FORM THÔNG TIN CÁ NHÂN',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        leading: const BackButton(),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // ── Họ và tên ──────────────────────────────
            const SectionLabel(text: 'Họ và tên'),
            TextFormField(
              controller: _nameController,
              validator: Validators.validateName,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              decoration: _inputDecoration('Nhập tên của bạn'),
            ),

            const SizedBox(height: 20),

            // ── Tuổi ───────────────────────────────────
            const SectionLabel(text: 'Tuổi'),
            TextFormField(
              controller: _ageController,
              validator: Validators.validateAge,
              autovalidateMode: AutovalidateMode.onUserInteraction,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: _inputDecoration('Nhập tuổi của bạn'),
            ),

            const SizedBox(height: 20),

            // ── Giới tính (Dropdown) ───────────────────
            const SectionLabel(text: 'Giới tính'),
            DropdownButtonFormField<String>(
              value: _selectedGender,
              decoration: _inputDecoration(null),
              items: _genderOptions
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedGender = value),
              icon: const Icon(Icons.keyboard_arrow_down),
              dropdownColor: Colors.white,
            ),

            const SizedBox(height: 20),

            // ── Tình trạng hôn nhân (Radio) ────────────
            const SectionLabel(text: 'Tình trạng hôn nhân'),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: _maritalOptions.map((option) {
                  return RadioListTile<String>(
                    title: Text(option, style: const TextStyle(fontSize: 14)),
                    value: option,
                    groupValue: _maritalStatus,
                    onChanged: (value) =>
                        setState(() => _maritalStatus = value!),
                    activeColor: const Color(0xFF1A2E3B),
                    contentPadding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
                    dense: true,
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // ── Mức thu nhập (Slider) ──────────────────
            const SectionLabel(text: 'Mức thu nhập'),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: IncomeSlider(
                value: _incomeLevel,
                onChanged: (v) => setState(() => _incomeLevel = v),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),

      // ── FAB Lưu ────────────────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: _onSave,
        backgroundColor: const Color(0xFF1A2E3B),
        foregroundColor: Colors.white,
        child: const Icon(Icons.save),
      ),
    );
  }

  InputDecoration _inputDecoration(String? hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
      filled: true,
      fillColor: Colors.white,
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Color(0xFF1A2E3B), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    );
  }
}