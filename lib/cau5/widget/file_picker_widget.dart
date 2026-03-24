import 'package:flutter/material.dart';

class FilePickerWidget extends StatelessWidget {
  final String? fileName;
  final String? errorText;
  final VoidCallback onPickFile;

  const FilePickerWidget({
    super.key,
    required this.fileName,
    required this.onPickFile,
    this.errorText,
  });

  @override
  Widget build(BuildContext context) {
    final hasError = errorText != null && errorText!.isNotEmpty;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label
        const Text(
          'CV (Định dạng: PDF, DOCX)',
          style: TextStyle(fontSize: 13, color: Colors.black54),
        ),
        const SizedBox(height: 8),

        // Row: nút chọn + tên file
        Row(
          children: [
            // Nút Chọn Tệp CV
            OutlinedButton(
              onPressed: onPickFile,
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.black87,
                side: BorderSide(
                  color: hasError ? Colors.red : Colors.grey.shade400,
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              child: const Text(
                'Chọn Tệp CV',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
              ),
            ),

            const SizedBox(width: 10),

            // Hiển thị tên file đã chọn
            if (fileName != null)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.picture_as_pdf,
                          color: Colors.red.shade700, size: 18),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          fileName!,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.red.shade700,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),

        // Error text
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              errorText!,
              style: const TextStyle(
                  color: Colors.red,
                  fontSize: 12,
                  fontWeight: FontWeight.w500),
            ),
          ),
      ],
    );
  }
}