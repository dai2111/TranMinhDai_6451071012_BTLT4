import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../utils/validators.dart';
import '../widget/file_picker_widget.dart';
import '../widget/labeled_text_field.dart';

class UploadScreen extends StatefulWidget {
  const UploadScreen({super.key});

  @override
  State<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends State<UploadScreen> {
  static const String _mssv = '6451071012';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  String? _pickedFileName;
  String? _fileError;
  bool _confirmed = false;
  bool _submitted = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // ── Chọn file CV ──────────────────────────────
  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'docx', 'doc'],
    );

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        _pickedFileName = result.files.first.name;
        _fileError = null;
      });
    }
  }

  // ── Submit ─────────────────────────────────────
  void _onSubmit() {
    setState(() {
      _submitted = true;
      _fileError = Validators.validateFile(_pickedFileName);
    });

    final formValid = _formKey.currentState!.validate();
    final fileValid = _fileError == null;

    if (!formValid || !fileValid) return;

    if (!_confirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Vui lòng xác nhận thông tin trước khi nộp!'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Nộp hồ sơ thành công!\n'
              'Tên: ${_nameController.text}\n'
              'Email: ${_emailController.text}\n'
              'File: $_pickedFileName',
        ),
        backgroundColor: const Color(0xFF1A3A4A),
        duration: const Duration(seconds: 4),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F6),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A3A4A),
        foregroundColor: Colors.white,
        leading: const Icon(Icons.menu),
        title: const Text(
          'Bài 5: Form upload hồ sơ',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        // ── MSSV ────────────────────────────────
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // ── Họ và tên ──────────────────────
            LabeledTextField(
              label: 'Họ và tên',
              hintText: 'Full Name',
              controller: _nameController,
              validator: Validators.validateFullName,
            ),

            const SizedBox(height: 20),

            // ── Email ──────────────────────────
            LabeledTextField(
              label: 'Email',
              hintText: 'Hint Email',
              controller: _emailController,
              validator: Validators.validateEmail,
              keyboardType: TextInputType.emailAddress,
            ),

            const SizedBox(height: 20),

            // ── File Picker ────────────────────
            const Text(
              'File Picker',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: FilePickerWidget(
                fileName: _pickedFileName,
                errorText: _submitted ? _fileError : null,
                onPickFile: _pickFile,
              ),
            ),

            const SizedBox(height: 20),

            // ── Checkbox xác nhận ──────────────
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: CheckboxListTile(
                value: _confirmed,
                onChanged: (val) =>
                    setState(() => _confirmed = val ?? false),
                title: const Text(
                  'Tôi xác nhận thông tin là chính xác.',
                  style: TextStyle(fontSize: 14),
                ),
                activeColor: const Color(0xFF1A3A4A),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding:
                const EdgeInsets.symmetric(horizontal: 8),
                dense: true,
              ),
            ),

            const SizedBox(height: 32),

            // ── Nút Nộp Hồ Sơ ─────────────────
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
                  'Nộp Hồ Sơ',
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
      ),
    );
  }
}