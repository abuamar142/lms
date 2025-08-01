import '../entities/material_entity.dart';

abstract class MaterialRepository {
  Future<MaterialEntity?> loadMaterialFromFile(String filePath);
  Future<List<MaterialEntity>> getRecentMaterials();
  Future<void> saveRecentMaterial(MaterialEntity material);
  Future<void> clearRecentMaterials();
}
