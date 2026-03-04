import 'package:poke/src/ui/views/main/views/region/region_view_model.dart';
import 'package:poke/src/data/services/api/main/api_region_service.dart';
import 'package:poke/src/data/repositories/main/region_repository.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class RegionBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiRegionService>(
      () => ApiRegionService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<RegionRepository>(
      () => RegionRepository(api: Get.find<ApiRegionService>()),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<RegionViewModel>(
      () => RegionViewModel(Get.find<RegionRepository>()),
    );
  }
}
