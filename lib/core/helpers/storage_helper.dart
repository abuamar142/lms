import 'package:shared_preferences/shared_preferences.dart';

import '../constants/app_constants.dart';

class StorageHelper {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Font Size
  static Future<void> saveFontSize(double fontSize) async {
    await _prefs.setDouble(AppConstants.fontSizeKey, fontSize);
  }

  static double getFontSize() {
    return _prefs.getDouble(AppConstants.fontSizeKey) ??
        AppConstants.defaultFontSize;
  }

  // Selected Font
  static Future<void> saveSelectedFont(String font) async {
    await _prefs.setString(AppConstants.selectedFontKey, font);
  }

  static String getSelectedFont() {
    return _prefs.getString(AppConstants.selectedFontKey) ??
        AppConstants.systemFont;
  }

  // Clear all data
  static Future<void> clearAll() async {
    await _prefs.clear();
  }
}
