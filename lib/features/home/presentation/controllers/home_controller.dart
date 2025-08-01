import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/helpers/snackbar_helper.dart';
import '../../../../core/helpers/storage_helper.dart';
import '../../../material/domain/entities/material_entity.dart';
import '../../../material/domain/usecases/material_usecases.dart';

class HomeController extends GetxController {
  final LoadMaterialUseCase loadMaterialUseCase;
  final GetRecentMaterialsUseCase getRecentMaterialsUseCase;
  final SaveRecentMaterialUseCase saveRecentMaterialUseCase;

  HomeController({
    required this.loadMaterialUseCase,
    required this.getRecentMaterialsUseCase,
    required this.saveRecentMaterialUseCase,
  });

  // Observables
  final Rx<MaterialEntity?> currentMaterial = Rx<MaterialEntity?>(null);
  final RxList<MaterialEntity> recentMaterials = <MaterialEntity>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool showFontSettings = false.obs;

  // Settings
  final RxDouble fontSize = AppConstants.defaultFontSize.obs;
  final RxString selectedFont = AppConstants.systemFont.obs;

  final List<String> fontOptions = [
    AppConstants.systemFont,
    AppConstants.amiriFont,
  ];

  @override
  void onInit() {
    super.onInit();
    _loadSettings();
    _loadRecentMaterials();
  }

  Future<void> pickAndLoadMarkdownFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: AppConstants.markdownExtensions,
      );

      if (result != null && result.files.single.path != null) {
        await loadMaterialFromFile(result.files.single.path!);
      }
    } catch (e) {
      SnackbarHelper.showError('Gagal memilih file: ${e.toString()}');
    }
  }

  Future<void> loadMaterialFromFile(String filePath) async {
    try {
      isLoading.value = true;

      final material = await loadMaterialUseCase.call(filePath);
      if (material != null) {
        currentMaterial.value = material;
        await saveRecentMaterialUseCase.call(material);
        await _loadRecentMaterials();
        SnackbarHelper.showSuccess('Materi berhasil dimuat');
      } else {
        SnackbarHelper.showError('Gagal memuat file markdown');
      }
    } catch (e) {
      SnackbarHelper.showError('Error: ${e.toString()}');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadRecentMaterial(MaterialEntity material) async {
    await loadMaterialFromFile(material.filePath);
  }

  void increaseFontSize() {
    if (fontSize.value < AppConstants.maxFontSize) {
      fontSize.value += 1;
      _saveFontSize();
    }
  }

  void decreaseFontSize() {
    if (fontSize.value > AppConstants.minFontSize) {
      fontSize.value -= 1;
      _saveFontSize();
    }
  }

  void changeFont(String font) {
    selectedFont.value = font;
    _saveSelectedFont();
  }

  void toggleFontSettings() {
    showFontSettings.value = !showFontSettings.value;
  }

  Future<void> clearRecentMaterials() async {
    try {
      // Clear from repository
      await loadMaterialUseCase.repository.clearRecentMaterials();

      // Clear from observable list
      recentMaterials.clear();

      SnackbarHelper.showSuccess('Riwayat berhasil dihapus');
    } catch (e) {
      SnackbarHelper.showError('Gagal menghapus riwayat');
    }
  }

  // Private methods
  void _loadSettings() {
    fontSize.value = StorageHelper.getFontSize();
    selectedFont.value = StorageHelper.getSelectedFont();
  }

  Future<void> _loadRecentMaterials() async {
    try {
      final materials = await getRecentMaterialsUseCase.call();
      recentMaterials.assignAll(materials);
    } catch (e) {
      SnackbarHelper.showError('Gagal memuat riwayat');
    }
  }

  void _saveFontSize() {
    StorageHelper.saveFontSize(fontSize.value);
  }

  void _saveSelectedFont() {
    StorageHelper.saveSelectedFont(selectedFont.value);
  }
}
