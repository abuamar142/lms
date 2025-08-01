import 'package:get/get.dart';

import '../../../material/data/datasources/material_local_datasource.dart';
import '../../../material/data/repositories/material_repository_impl.dart';
import '../../../material/domain/repositories/material_repository.dart';
import '../../../material/domain/usecases/material_usecases.dart';
import '../controllers/home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Data Sources
    Get.put<MaterialLocalDataSource>(MaterialLocalDataSourceImpl());

    // Repositories
    Get.put<MaterialRepository>(
      MaterialRepositoryImpl(
        localDataSource: Get.find<MaterialLocalDataSource>(),
      ),
    );

    // Use Cases
    Get.put(LoadMaterialUseCase(Get.find<MaterialRepository>()));
    Get.put(GetRecentMaterialsUseCase(Get.find<MaterialRepository>()));
    Get.put(SaveRecentMaterialUseCase(Get.find<MaterialRepository>()));

    // Controllers
    Get.put(
      HomeController(
        loadMaterialUseCase: Get.find(),
        getRecentMaterialsUseCase: Get.find(),
        saveRecentMaterialUseCase: Get.find(),
      ),
    );
  }
}
