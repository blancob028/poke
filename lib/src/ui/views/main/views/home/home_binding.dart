import 'package:poke/src/ui/views/main/views/home/home_view_model.dart';
import 'package:poke/src/data/services/api/main/api_home_service.dart';
import 'package:poke/src/data/repositories/main/home_repository.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';
import 'package:get/get.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiHomeService>(
      () => ApiHomeService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<HomeRepository>(
      () => HomeRepository(
        api: Get.find<ApiHomeService>(),
        hive: Get.find<HiveService>(),
      ),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<HomeViewModel>(
      () => HomeViewModel(Get.find<HomeRepository>()),
    );
  }
}
