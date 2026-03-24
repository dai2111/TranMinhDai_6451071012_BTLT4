class Validators {
  /// Kiểm tra tên không được để trống
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập họ và tên';
    }
    return null;
  }

  /// Kiểm tra tuổi > 0
  static String? validateAge(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Vui lòng nhập tuổi';
    }
    final age = int.tryParse(value.trim());
    if (age == null) {
      return 'Tuổi phải là số nguyên';
    }
    if (age <= 0) {
      return 'Tuổi phải > 0';
    }
    if (age > 150) {
      return 'Tuổi không hợp lệ';
    }
    return null;
  }
}