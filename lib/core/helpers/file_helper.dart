import 'dart:io';

class FileHelper {
  static Future<bool> fileExists(String path) async {
    try {
      final file = File(path);
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  static Future<String?> readFile(String path) async {
    try {
      final file = File(path);
      if (await file.exists()) {
        return await file.readAsString();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static bool isMarkdownFile(String path) {
    final extension = path.split('.').last.toLowerCase();
    return ['md', 'markdown'].contains(extension);
  }

  static String getFileName(String path) {
    return path.split('/').last;
  }

  static String getFileExtension(String path) {
    return path.split('.').last.toLowerCase();
  }
}
