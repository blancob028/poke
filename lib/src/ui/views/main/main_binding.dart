import 'package:poke/src/data/services/api/main/api_main_service.dart';
import 'package:poke/src/data/repositories/main/main_repository.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:poke/src/ui/views/main/main_view_model.dart';
import 'package:get/get.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiMainService>(
      () => ApiMainService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<MainRepository>(
      () => MainRepository(Get.find<ApiMainService>()),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<MainViewModel>(
      () => MainViewModel(Get.find<MainRepository>()),
    );
  }
}
