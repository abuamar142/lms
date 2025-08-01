import 'package:equatable/equatable.dart';

class SettingsEntity extends Equatable {
  final double fontSize;
  final String selectedFont;
  final bool isDarkMode;
  final bool showLineNumbers;
  final bool enableAutoSave;

  const SettingsEntity({
    required this.fontSize,
    required this.selectedFont,
    required this.isDarkMode,
    this.showLineNumbers = false,
    this.enableAutoSave = true,
  });

  SettingsEntity copyWith({
    double? fontSize,
    String? selectedFont,
    bool? isDarkMode,
    bool? showLineNumbers,
    bool? enableAutoSave,
  }) {
    return SettingsEntity(
      fontSize: fontSize ?? this.fontSize,
      selectedFont: selectedFont ?? this.selectedFont,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      showLineNumbers: showLineNumbers ?? this.showLineNumbers,
      enableAutoSave: enableAutoSave ?? this.enableAutoSave,
    );
  }

  @override
  List<Object?> get props => [
    fontSize,
    selectedFont,
    isDarkMode,
    showLineNumbers,
    enableAutoSave,
  ];
}
