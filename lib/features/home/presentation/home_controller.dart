import 'dart:io';

import 'package:get/get.dart';

class HomeController extends GetxController {
  var mdFilePath = ''.obs;
  var mdContent = ''.obs;
  var markdownFontSize = 12.0.obs;
  var counter = 0.obs;
  var showFontSettings = false.obs;

  var selectedFont = 'System'.obs;
  final fontOptions = ['System', 'Amiri'];

  Future<void> openMarkdownFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      mdFilePath.value = path;
      mdContent.value = await file.readAsString();
    }
  }

  void increaseFontSize() {
    if (markdownFontSize.value < 32) {
      markdownFontSize.value += 1;
    }
  }

  void decreaseFontSize() {
    if (markdownFontSize.value > 8) {
      markdownFontSize.value -= 1;
    }
  }

  void increment() {
    counter++;
  }
}
