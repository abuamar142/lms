import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:get/get.dart';

import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final HomeController controller = Get.put(HomeController());

  Future<void> _pickMarkdownFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['md'],
    );
    if (result != null && result.files.single.path != null) {
      await controller.openMarkdownFile(result.files.single.path!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.folder_open),
            tooltip: 'Open Markdown File',
            onPressed: _pickMarkdownFile,
          ),
        ],
      ),
      body: Obx(
        () => controller.mdContent.value.isNotEmpty
            ? Stack(
                children: [
                  Positioned.fill(
                    child: Markdown(
                      data: controller.mdContent.value,
                      styleSheet: MarkdownStyleSheet(
                        p: TextStyle(
                          fontSize: controller.markdownFontSize.value,
                          fontFamily: controller.selectedFont.value,
                        ),
                        h1: TextStyle(
                          fontSize: controller.markdownFontSize.value + 10,
                          fontWeight: FontWeight.bold,
                          fontFamily: controller.selectedFont.value,
                        ),
                        h2: TextStyle(
                          fontSize: controller.markdownFontSize.value + 6,
                          fontWeight: FontWeight.bold,
                          fontFamily: controller.selectedFont.value,
                        ),
                        h3: TextStyle(
                          fontSize: controller.markdownFontSize.value + 2,
                          fontWeight: FontWeight.bold,
                          fontFamily: controller.selectedFont.value,
                        ),
                        tableBody: TextStyle(
                          fontSize: controller.markdownFontSize.value,
                          fontFamily: controller.selectedFont.value,
                        ),
                        code: TextStyle(
                          fontSize: controller.markdownFontSize.value,
                          fontFamily: 'Courier',
                        ),
                      ),
                    ),
                  ),
                  Obx(
                    () => controller.showFontSettings.value
                        ? Positioned(
                            bottom: 16,
                            right: 16,
                            child: Material(
                              color: Colors.transparent,
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.7),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.remove,
                                            color: Colors.white,
                                          ),
                                          tooltip: 'Perkecil Teks',
                                          onPressed:
                                              controller.decreaseFontSize,
                                        ),
                                        Obx(
                                          () => Text(
                                            controller.markdownFontSize.value
                                                .toInt()
                                                .toString(),
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.add,
                                            color: Colors.white,
                                          ),
                                          tooltip: 'Perbesar Teks',
                                          onPressed:
                                              controller.increaseFontSize,
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    DropdownButton<String>(
                                      value: controller.selectedFont.value,
                                      dropdownColor: Colors.black87,
                                      style: const TextStyle(
                                        color: Colors.white,
                                      ),
                                      items: controller.fontOptions
                                          .map(
                                            (font) => DropdownMenuItem(
                                              value: font,
                                              child: Text(
                                                font,
                                                style: TextStyle(
                                                  fontFamily: font,
                                                  color: Colors.white,
                                                ),
                                              ),
                                            ),
                                          )
                                          .toList(),
                                      onChanged: (val) {
                                        if (val != null) {
                                          controller.selectedFont.value = val;
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 8),
                                    TextButton(
                                      onPressed: () =>
                                          controller.showFontSettings.value =
                                              false,
                                      child: const Text(
                                        'Tutup',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        : Positioned(
                            bottom: 16,
                            right: 16,
                            child: FloatingActionButton(
                              mini: true,
                              backgroundColor: Colors.black.withValues(
                                alpha: 0.7,
                              ),
                              child: const Icon(
                                Icons.settings,
                                color: Colors.white,
                              ),
                              onPressed: () =>
                                  controller.showFontSettings.value = true,
                            ),
                          ),
                  ),
                ],
              )
            : const Center(child: Text('No markdown file loaded.')),
      ),
    );
  }
}
