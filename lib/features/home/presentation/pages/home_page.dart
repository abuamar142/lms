import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../controllers/home_controller.dart';
import '../widgets/app_drawer.dart';
import '../widgets/font_settings_panel.dart';
import '../widgets/material_viewer_widget.dart';
import '../widgets/recent_materials_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.folder_open),
            tooltip: 'Buka File Markdown',
            onPressed: controller.pickAndLoadMarkdownFile,
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.currentMaterial.value == null) {
          return _buildEmptyState(controller);
        }

        return _buildMaterialView(controller);
      }),
    );
  }

  Widget _buildEmptyState(HomeController controller) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.mediumSpacing),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.description_outlined,
              size: 80,
              color: Get.theme.colorScheme.outline,
            ),
            const SizedBox(height: AppConstants.mediumSpacing),
            Text(
              'Belum ada materi yang dimuat',
              style: Get.textTheme.headlineSmall?.copyWith(
                color: Get.theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.smallSpacing),
            Text(
              'Pilih file markdown untuk mulai belajar',
              style: Get.textTheme.bodyMedium?.copyWith(
                color: Get.theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.largeSpacing),
            ElevatedButton.icon(
              onPressed: controller.pickAndLoadMarkdownFile,
              icon: const Icon(Icons.folder_open),
              label: const Text('Pilih File'),
            ),
            const SizedBox(height: AppConstants.largeSpacing),
            Obx(() {
              if (controller.recentMaterials.isNotEmpty) {
                return Expanded(
                  child: RecentMaterialsWidget(
                    materials: controller.recentMaterials,
                    onMaterialTap: controller.loadRecentMaterial,
                  ),
                );
              }
              return const SizedBox.shrink();
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildMaterialView(HomeController controller) {
    return Stack(
      children: [
        MaterialViewerWidget(
          material: controller.currentMaterial.value!,
          fontSize: controller.fontSize.value,
          fontFamily: controller.selectedFont.value,
        ),
        Obx(
          () => controller.showFontSettings.value
              ? Positioned(
                  bottom: AppConstants.mediumSpacing,
                  right: AppConstants.mediumSpacing,
                  child: FontSettingsPanel(controller: controller),
                )
              : Positioned(
                  bottom: AppConstants.mediumSpacing,
                  right: AppConstants.mediumSpacing,
                  child: FloatingActionButton(
                    mini: true,
                    backgroundColor: Get.theme.colorScheme.primaryContainer,
                    foregroundColor: Get.theme.colorScheme.onPrimaryContainer,
                    onPressed: controller.toggleFontSettings,
                    child: const Icon(Icons.settings),
                  ),
                ),
        ),
      ],
    );
  }
}
