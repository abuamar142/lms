class AppConstants {
  // App Info
  static const String appName = 'LMS';
  static const String appVersion = '1.0.0+1';
  static const String appDescription =
      'Aplikasi Learning Management System (LMS) ini merupakan pengganti LKS untuk mata pelajaran Bahasa Arab kelas 7';

  // Profile Info
  static const String teacherName = 'Andi S.Ag, M.Pd.I';
  static const String teacherEmail = 'andi@example.com';
  static const String teacherNIP = '1234567890';
  static const String teacherSubject = 'Bahasa Arab';

  // Storage Keys
  static const String fontSizeKey = 'font_size';
  static const String selectedFontKey = 'selected_font';
  static const String themeKey = 'theme_mode';

  // Font Constraints
  static const double minFontSize = 8.0;
  static const double maxFontSize = 32.0;
  static const double defaultFontSize = 14.0;

  // Fonts
  static const String systemFont = 'System';
  static const String amiriFont = 'Amiri';

  // File Extensions
  static const List<String> markdownExtensions = ['md', 'markdown'];

  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 400);

  // Spacing
  static const double smallSpacing = 8.0;
  static const double mediumSpacing = 16.0;
  static const double largeSpacing = 24.0;
}
