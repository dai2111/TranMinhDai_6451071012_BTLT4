import 'package:flutter/material.dart';
import '../widget/section_header.dart';
import '../widget/validate_error_banner.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  static const String _mssv = '6451071012';

  // Sở thích
  final List<Map<String, dynamic>> _interests = [
    {'key': 'movies', 'label': 'Phim ảnh (Movies)', 'icon': Icons.movie,     'checked': false},
    {'key': 'sports', 'label': 'Thể thao (Sports)', 'icon': Icons.sports,    'checked': false},
    {'key': 'music',  'label': 'Âm nhạc (Music)',   'icon': Icons.music_note,'checked': false},
    {'key': 'travel', 'label': 'Du lịch (Travel)',  'icon': Icons.luggage,   'checked': false},
  ];

  // Mức độ hài lòng
  final List<Map<String, dynamic>> _satisfactionOptions = [
    {'label': 'Hài lòng (Satisfied)',         'icon': Icons.sentiment_satisfied_alt},
    {'label': 'Bình thường (Neutral)',         'icon': Icons.sentiment_neutral},
    {'label': 'Chưa hài lòng (Unsatisfied)',   'icon': Icons.sentiment_dissatisfied},
  ];
  String? _selectedSatisfaction;

  final TextEditingController _noteController = TextEditingController();
  bool _showValidateError = false;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  bool get _hasAnyInterestSelected =>
      _interests.any((i) => i['checked'] == true);

  void _onSubmit() {
    setState(() {
      _showValidateError = !_hasAnyInterestSelected;
    });

    if (!_hasAnyInterestSelected) return;

    final selected = _interests
        .where((i) => i['checked'] == true)
        .map((i) => i['label'])
        .join(', ');

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Gửi thành công!\nSở thích: $selected\n'
              'Hài lòng: ${_selectedSatisfaction ?? "Chưa chọn"}\n'
              'Ghi chú: ${_noteController.text.isEmpty ? "Không có" : _noteController.text}',
        ),
        backgroundColor: const Color(0xFF2196F3),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
        title: const Text(
          'Survey',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        // ── MSSV hiển thị rõ ràng ở góc phải AppBar ──
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.25),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white70, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.badge, size: 14, color: Colors.white),
                SizedBox(width: 4),
                Text(
                  _mssv,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        children: [
          // ── SỞ THÍCH ────────────────────────────────
          const SectionHeader(text: 'SỞ THÍCH (INTERESTS)'),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: _interests.asMap().entries.map((entry) {
                final i = entry.key;
                final item = entry.value;
                final isLast = i == _interests.length - 1;
                return Column(
                  children: [
                    CheckboxListTile(
                      value: item['checked'],
                      onChanged: (val) {
                        setState(() {
                          _interests[i]['checked'] = val;
                          if (val == true) _showValidateError = false;
                        });
                      },
                      title: Text(
                        item['label'],
                        style: const TextStyle(fontSize: 14),
                      ),
                      secondary: Icon(item['icon'],
                          size: 22, color: Colors.black54),
                      activeColor: const Color(0xFF2196F3),
                      controlAffinity: ListTileControlAffinity.trailing,
                      dense: true,
                    ),
                    if (!isLast)
                      Divider(height: 1, color: Colors.grey.shade200),
                  ],
                );
              }).toList(),
            ),
          ),

          // Validate error
          if (_showValidateError)
            ValidateErrorBanner(
              message: 'Bạn phải chọn ít nhất 1 sở thích',
            ),

          // ── MỨC ĐỘ HÀI LÒNG ────────────────────────
          const SectionHeader(text: 'MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)'),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Colors.grey.shade200),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: _satisfactionOptions.asMap().entries.map((entry) {
                final i = entry.key;
                final option = entry.value;
                final isLast = i == _satisfactionOptions.length - 1;
                return Column(
                  children: [
                    RadioListTile<String>(
                      value: option['label'],
                      groupValue: _selectedSatisfaction,
                      onChanged: (val) =>
                          setState(() => _selectedSatisfaction = val),
                      title: Text(
                        option['label'],
                        style: const TextStyle(fontSize: 14),
                      ),
                      secondary: Icon(option['icon'],
                          size: 22, color: Colors.black45),
                      activeColor: const Color(0xFF2196F3),
                      controlAffinity: ListTileControlAffinity.trailing,
                      dense: true,
                    ),
                    if (!isLast)
                      Divider(height: 1, color: Colors.grey.shade200),
                  ],
                );
              }).toList(),
            ),
          ),

          // ── GHI CHÚ THÊM ────────────────────────────
          const SectionHeader(text: 'GHI CHÚ THÊM (ADDITIONAL NOTES)'),
          TextField(
            controller: _noteController,
            maxLines: 3,
            decoration: InputDecoration(
              hintText: 'Ghi chú thêm...',
              hintStyle:
              const TextStyle(color: Colors.grey, fontSize: 14),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.all(14),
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
                borderSide:
                const BorderSide(color: Color(0xFF2196F3), width: 2),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ── NÚT GỬI ─────────────────────────────────
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: _onSubmit,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2196F3),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 2,
              ),
              child: const Text(
                'Gửi Khảo Sát',
                style:
                TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}