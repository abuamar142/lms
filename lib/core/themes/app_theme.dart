import 'package:flutter/material.dart';

class AppTheme {
  // Warm Color Palette - Eye-friendly colors
  static const Color _primaryBlue = Color(0xFF2196F3); // Material Blue
  static const Color _secondaryBlue = Color(0xFF1976D2); // Darker Blue

  static const Color _creamBackground = Color(0xFFFFF8E1); // Warm cream
  static const Color _warmWhite = Color(0xFFFFFDF7); // Slightly warm white
  static const Color _softOrange = Color(0xFFFFE0B2); // Soft orange
  static const Color _lightOrange = Color(0xFFFFF3E0); // Very light orange

  static const Color _textDark = Color(0xFF2E2E2E); // Soft dark text
  static const Color _textMedium = Color(0xFF5A5A5A); // Medium gray text

  static const Color _borderColor = Color(0xFFE8E8E8); // Soft border
  static const Color _dividerColor = Color(0xFFF0F0F0); // Light divider

  static ThemeData get warmTheme {
    final ColorScheme colorScheme = ColorScheme.fromSeed(
      seedColor: _primaryBlue,
      brightness: Brightness.light,
      surface: _warmWhite,
      onSurface: _textDark,
      background: _creamBackground,
      onBackground: _textDark,
      primaryContainer: _lightOrange,
      onPrimaryContainer: _textDark,
      secondaryContainer: _softOrange,
      onSecondaryContainer: _textDark,
      surfaceVariant: _softOrange,
      onSurfaceVariant: _textMedium,
      outline: _borderColor,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,

      // Background color
      scaffoldBackgroundColor: _creamBackground,

      // AppBar theme
      appBarTheme: const AppBarTheme(
        backgroundColor: _warmWhite,
        foregroundColor: _textDark,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          color: _textDark,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: _primaryBlue),
      ),

      // Card theme
      cardTheme: CardThemeData(
        color: _warmWhite,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),

      // Drawer theme
      drawerTheme: const DrawerThemeData(
        backgroundColor: _warmWhite,
        elevation: 8,
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightOrange,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _primaryBlue, width: 2),
        ),
      ),

      // Button themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _primaryBlue,
          foregroundColor: Colors.white,
          elevation: 2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _primaryBlue,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _primaryBlue,
          side: const BorderSide(color: _primaryBlue),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Icon theme
      iconTheme: const IconThemeData(color: _primaryBlue, size: 24),

      // List tile theme
      listTileTheme: const ListTileThemeData(
        tileColor: Colors.transparent,
        selectedTileColor: _lightOrange,
        iconColor: _primaryBlue,
        textColor: _textDark,
      ),

      // Divider theme
      dividerTheme: const DividerThemeData(
        color: _dividerColor,
        thickness: 1,
        space: 1,
      ),

      // Dialog theme
      dialogTheme: DialogThemeData(
        backgroundColor: _warmWhite,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        titleTextStyle: const TextStyle(
          color: _textDark,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(color: _textMedium, fontSize: 16),
      ),

      // SnackBar theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: _secondaryBlue,
        contentTextStyle: const TextStyle(color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // Deprecated - keeping for backward compatibility
  static ThemeData get lightTheme => warmTheme;
  static ThemeData get darkTheme => warmTheme;
}
