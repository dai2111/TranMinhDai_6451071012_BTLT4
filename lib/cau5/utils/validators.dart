class Validators {
  /// Kiểm tra họ tên không được để trống
  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập họ và tên';
    }
    return null;
  }

  /// Kiểm tra email hợp lệ
  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập email';
    }
    final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.\w{2,}$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Email không hợp lệ';
    }
    return null;
  }

  /// Kiểm tra file CV đã được chọn chưa
  static String? validateFile(String? fileName) {
    if (fileName == null || fileName.trim().isEmpty) {
      return 'Vui lòng upload CV của bạn!';
    }
    return null;
  }
}