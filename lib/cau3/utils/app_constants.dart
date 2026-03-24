class AppConstants {
  static const String mssv = '6451071012';

  static const List<Map<String, dynamic>> interests = [
    {'key': 'movies', 'label': 'Phim ảnh (Movies)', 'icon': Icons_movies},
    {'key': 'sports', 'label': 'Thể thao (Sports)', 'icon': Icons_sports},
    {'key': 'music',  'label': 'Âm nhạc (Music)',   'icon': Icons_music},
    {'key': 'travel', 'label': 'Du lịch (Travel)',  'icon': Icons_travel},
  ];

  static const List<String> satisfactionOptions = [
    'Hài lòng (Satisfied)',
    'Bình thường (Neutral)',
    'Chưa hài lòng (Unsatisfied)',
  ];
}

// Giả lập icon keys để dùng trong screen
class Icons_movies {}
class Icons_sports {}
class Icons_music {}
class Icons_travel {}