import 'dart:math';

import '../../../../core/helpers/file_helper.dart';
import '../../domain/entities/material_entity.dart';
import '../../domain/repositories/material_repository.dart';
import '../datasources/material_local_datasource.dart';
import '../models/material_model.dart';

class MaterialRepositoryImpl implements MaterialRepository {
  final MaterialLocalDataSource localDataSource;

  MaterialRepositoryImpl({required this.localDataSource});

  @override
  Future<MaterialEntity?> loadMaterialFromFile(String filePath) async {
    try {
      final content = await localDataSource.loadMarkdownFile(filePath);
      if (content == null) return null;

      final fileName = FileHelper.getFileName(filePath);
      final title = fileName.replaceAll('.md', '').replaceAll('_', ' ');

      final material = MaterialModel(
        id: _generateId(),
        title: _formatTitle(title),
        content: content,
        filePath: filePath,
        createdAt: DateTime.now(),
        lastOpened: DateTime.now(),
      );

      // Save to recent materials
      await localDataSource.saveRecentMaterial(material);

      return material;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<MaterialEntity>> getRecentMaterials() async {
    try {
      final materials = await localDataSource.getRecentMaterials();
      return materials.cast<MaterialEntity>();
    } catch (e) {
      return [];
    }
  }

  @override
  Future<void> saveRecentMaterial(MaterialEntity material) async {
    try {
      final materialModel = MaterialModel.fromEntity(material);
      await localDataSource.saveRecentMaterial(materialModel);
    } catch (e) {
      // Handle error silently
    }
  }

  @override
  Future<void> clearRecentMaterials() async {
    try {
      await localDataSource.clearRecentMaterials();
    } catch (e) {
      // Handle error silently
    }
  }

  String _generateId() {
    final random = Random();
    return DateTime.now().millisecondsSinceEpoch.toString() +
        random.nextInt(1000).toString();
  }

  String _formatTitle(String title) {
    // Convert snake_case and kebab-case to Title Case
    return title
        .split(RegExp(r'[_-]'))
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : word,
        )
        .join(' ');
  }
}
