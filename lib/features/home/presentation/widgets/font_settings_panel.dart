import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/constants/app_styles.dart';
import '../controllers/home_controller.dart';

class FontSettingsPanel extends StatelessWidget {
  final HomeController controller;

  const FontSettingsPanel({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: AppDimensions.mediumElevation,
      borderRadius: BorderRadius.circular(AppDimensions.mediumRadius),
      color: Get.theme.colorScheme.surface,
      child: Container(
        width: 300,
        padding: const EdgeInsets.all(AppConstants.mediumSpacing),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimensions.mediumRadius),
          border: Border.all(
            color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pengaturan Tampilan',
                  style: Get.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                IconButton(
                  onPressed: controller.toggleFontSettings,
                  icon: const Icon(Icons.close),
                  iconSize: AppDimensions.mediumIcon,
                ),
              ],
            ),
            const SizedBox(height: AppConstants.mediumSpacing),

            // Font Size Controls
            _buildFontSizeControls(),
            const SizedBox(height: AppConstants.mediumSpacing),

            // Font Family Selection
            _buildFontFamilySelection(),
          ],
        ),
      ),
    );
  }

  Widget _buildFontSizeControls() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ukuran Font',
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppConstants.smallSpacing),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              onPressed: controller.decreaseFontSize,
              icon: const Icon(Icons.remove_circle_outline),
              tooltip: 'Perkecil Font',
            ),
            Obx(
              () => Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.mediumSpacing,
                  vertical: AppConstants.smallSpacing,
                ),
                decoration: BoxDecoration(
                  color: Get.theme.colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(
                    AppDimensions.smallRadius,
                  ),
                ),
                child: Text(
                  '${controller.fontSize.value.toInt()}',
                  style: Get.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Get.theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: controller.increaseFontSize,
              icon: const Icon(Icons.add_circle_outline),
              tooltip: 'Perbesar Font',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFontFamilySelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Jenis Font',
          style: Get.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: AppConstants.smallSpacing),
        Obx(
          () => Wrap(
            spacing: AppConstants.smallSpacing,
            children: controller.fontOptions.map((font) {
              final isSelected = controller.selectedFont.value == font;
              return ChoiceChip(
                label: Text(font),
                selected: isSelected,
                onSelected: (selected) {
                  if (selected) {
                    controller.changeFont(font);
                  }
                },
                backgroundColor: Get.theme.colorScheme.surfaceContainerHighest,
                selectedColor: Get.theme.colorScheme.primaryContainer,
                labelStyle: TextStyle(
                  color: isSelected
                      ? Get.theme.colorScheme.onPrimaryContainer
                      : Get.theme.colorScheme.onSurfaceVariant,
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
