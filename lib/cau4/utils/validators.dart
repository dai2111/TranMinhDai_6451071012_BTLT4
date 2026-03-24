class Validators {
  /// Kiểm tra ngày không được trong quá khứ
  static String? validateDate(DateTime? date) {
    if (date == null) {
      return 'Vui lòng chọn ngày';
    }
    final today = DateTime.now();
    final todayOnly = DateTime(today.year, today.month, today.day);
    final selectedOnly = DateTime(date.year, date.month, date.day);
    if (selectedOnly.isBefore(todayOnly)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  /// Kiểm tra giờ đã chọn chưa
  static String? validateTime(String? time) {
    if (time == null || time.isEmpty) {
      return 'Vui lòng chọn giờ';
    }
    return null;
  }

  /// Kiểm tra dịch vụ đã chọn chưa
  static String? validateService(String? service) {
    if (service == null || service.isEmpty) {
      return 'Vui lòng chọn dịch vụ';
    }
    return null;
  }
}