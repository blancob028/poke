import 'package:poke/src/ui/views/main/views/favorites/favorites_view_model.dart';
import 'package:poke/src/data/services/api/main/api_favorites_service.dart';
import 'package:poke/src/data/repositories/main/favorites_repository.dart';
import 'package:poke/src/data/services/local/hive_services.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class FavoritesBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiFavoritesService>(
      () => ApiFavoritesService(Get.find<ApiService>()),
    );
    
    ///| REPOSITORIES |-///
    Get.lazyPut<FavoritesRepository>(
      () => FavoritesRepository(
        hive: Get.find<HiveService>(),
        api: Get.find<ApiFavoritesService>(),
      ),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<FavoritesViewModel>(
      () => FavoritesViewModel(Get.find<FavoritesRepository>()),
    );
  }
}
