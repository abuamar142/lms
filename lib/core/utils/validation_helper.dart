class ValidationHelper {
  static String? validateRequired(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName wajib diisi';
    }
    return null;
  }

  static String? validateFontSize(double? value) {
    if (value == null) {
      return 'Ukuran font tidak valid';
    }
    if (value < 8.0 || value > 32.0) {
      return 'Ukuran font harus antara 8 dan 32';
    }
    return null;
  }

  static bool isValidMarkdownExtension(String fileName) {
    final extension = fileName.split('.').last.toLowerCase();
    return ['md', 'markdown'].contains(extension);
  }
}
