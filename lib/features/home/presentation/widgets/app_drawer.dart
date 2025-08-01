import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/widgets/about_app_widget.dart';
import '../controllers/home_controller.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Drawer(
      child: Column(
        children: [
          DrawerHeader(
            margin: EdgeInsets.zero,
            padding: const EdgeInsets.all(AppConstants.mediumSpacing),
            decoration: BoxDecoration(
              color: Get.theme.colorScheme.primaryContainer,
            ),
            child: SizedBox(
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school,
                    size: 48,
                    color: Get.theme.colorScheme.onPrimaryContainer,
                  ),
                  const SizedBox(height: AppConstants.smallSpacing),
                  Text(
                    AppConstants.appName,
                    style: Get.textTheme.headlineSmall?.copyWith(
                      color: Get.theme.colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Learning Management System',
                    style: Get.textTheme.bodyMedium?.copyWith(
                      color: Get.theme.colorScheme.onPrimaryContainer
                          .withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                ListTile(
                  leading: const Icon(Icons.home),
                  title: const Text('Beranda'),
                  onTap: () {
                    Get.back();
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.folder_open),
                  title: const Text('Buka File'),
                  onTap: () {
                    Get.back();
                    controller.pickAndLoadMarkdownFile();
                  },
                ),
                Obx(() {
                  if (controller.recentMaterials.isNotEmpty) {
                    return ExpansionTile(
                      leading: const Icon(Icons.history),
                      title: const Text('Materi Terbaru'),
                      children: controller.recentMaterials.take(5).map((
                        material,
                      ) {
                        return ListTile(
                          leading: const Icon(Icons.description_outlined),
                          title: Text(
                            material.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            _getFileName(material.filePath),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          onTap: () {
                            Get.back();
                            controller.loadRecentMaterial(material);
                          },
                        );
                      }).toList(),
                    );
                  }
                  return const SizedBox.shrink();
                }),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Pengaturan Font'),
                  onTap: () {
                    Get.back();
                    controller.showFontSettings.value = true;
                  },
                ),
                if (controller.recentMaterials.isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.clear_all),
                    title: const Text('Hapus Riwayat'),
                    onTap: () {
                      Get.back();
                      _showClearHistoryDialog(controller);
                    },
                  ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(AppConstants.mediumSpacing),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: Get.theme.colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Get.back();
                      showAboutAppDialog(Get.context!);
                    },
                    icon: const Icon(Icons.info_outline),
                    label: const Text('Tentang Aplikasi'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.mediumSpacing,
                        vertical: AppConstants.smallSpacing,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _getFileName(String path) {
    return path.split('/').last;
  }

  void _showClearHistoryDialog(HomeController controller) {
    Get.dialog(
      AlertDialog(
        title: const Text('Hapus Riwayat'),
        content: const Text(
          'Apakah Anda yakin ingin menghapus semua riwayat materi?',
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Get.back();
              controller.clearRecentMaterials();
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
