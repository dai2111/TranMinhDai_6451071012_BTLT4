import 'package:flutter/material.dart';
import '../utils/validators.dart';
import '../widget/date_picker_field.dart';
import '../widget/time_picker_field.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  static const String _mssv = '6451071012';

  DateTime? _selectedDate;
  String? _selectedTime;
  String? _selectedService;

  String? _dateError;
  String? _timeError;
  String? _serviceError;

  bool _submitted = false;

  final List<String> _services = [
    'Kiểm tra tổng quát',
    'Dịch vụ 2',
    'Dịch vụ 3',
    'Dịch vụ 4',
    'Dịch vụ 5',
  ];

  // ── Mở Date Picker ────────────────────────────
  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF1A2E3B),
            onPrimary: Colors.white,
            surface: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateError = Validators.validateDate(picked);
      });
    }
  }

  // ── Mở Time Picker ────────────────────────────
  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFF1A2E3B),
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() {
        _selectedTime =
        '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
        _timeError = null;
      });
    }
  }

  // ── Submit ─────────────────────────────────────
  void _onSubmit() {
    setState(() {
      _submitted = true;
      _dateError = Validators.validateDate(_selectedDate);
      _timeError = Validators.validateTime(_selectedTime);
      _serviceError = Validators.validateService(_selectedService);
    });

    if (_dateError != null || _timeError != null || _serviceError != null) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Đặt lịch thành công!\n'
              'Ngày: ${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year} | '
              'Giờ: $_selectedTime\n'
              'Dịch vụ: $_selectedService',
        ),
        backgroundColor: const Color(0xFF1A2E3B),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A2E3B),
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          'ĐẶT LỊCH HẸN',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: 1,
          ),
        ),
        actions: [
          // ── MSSV ─────────────────────────────
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white60),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.badge, size: 13, color: Colors.white),
                SizedBox(width: 4),
                Text(
                  _mssv,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // ── Chọn ngày ──────────────────────────
          _buildLabel('Chọn ngày'),
          DatePickerField(
            selectedDate: _selectedDate,
            errorText: _submitted ? _dateError : null,
            onTap: _pickDate,
          ),

          const SizedBox(height: 20),

          // ── Chọn giờ ──────────────────────────
          _buildLabel('Chọn giờ'),
          TimePickerField(
            selectedTime: _selectedTime,
            errorText: _submitted ? _timeError : null,
            onTap: _pickTime,
          ),

          const SizedBox(height: 20),

          // ── Chọn dịch vụ (Dropdown) ────────────
          _buildLabel('Chọn dịch vụ'),
          DropdownButtonFormField<String>(
            value: _selectedService,
            hint: const Text(
              'Chọn dịch vụ',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
            items: _services
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
            onChanged: (val) => setState(() {
              _selectedService = val;
              _serviceError = null;
            }),
            validator: Validators.validateService,
            autovalidateMode: _submitted
                ? AutovalidateMode.always
                : AutovalidateMode.disabled,
            icon: const Icon(Icons.keyboard_arrow_down),
            dropdownColor: Colors.white,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: Colors.grey.shade400),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide:
                const BorderSide(color: Color(0xFF1A2E3B), width: 2),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: const BorderSide(color: Colors.red),
              ),
            ),
          ),

          const SizedBox(height: 36),

          // ── Nút xác nhận ──────────────────────
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: _onSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE8A030),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 2,
              ),
              child: const Text(
                'Xác nhận Đặt lịch',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }
}