import '../entities/material_entity.dart';
import '../repositories/material_repository.dart';

class LoadMaterialUseCase {
  final MaterialRepository repository;

  LoadMaterialUseCase(this.repository);

  Future<MaterialEntity?> call(String filePath) async {
    return await repository.loadMaterialFromFile(filePath);
  }
}

class GetRecentMaterialsUseCase {
  final MaterialRepository repository;

  GetRecentMaterialsUseCase(this.repository);

  Future<List<MaterialEntity>> call() async {
    return await repository.getRecentMaterials();
  }
}

class SaveRecentMaterialUseCase {
  final MaterialRepository repository;

  SaveRecentMaterialUseCase(this.repository);

  Future<void> call(MaterialEntity material) async {
    final updatedMaterial = material.copyWith(lastOpened: DateTime.now());
    await repository.saveRecentMaterial(updatedMaterial);
  }
}
