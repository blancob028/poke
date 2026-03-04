import 'package:poke/src/ui/views/others/splash/splash_view_model.dart';
import 'package:poke/src/data/services/api/api_splash_service.dart';
import 'package:poke/src/data/repositories/splash_repository.dart';
import 'package:poke/src/data/services/local/hive_services.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiSplashService>(
      () => ApiSplashService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<SplashRepository>(
      () => SplashRepository(
        hive: Get.find<HiveService>(),
        api: Get.find<ApiSplashService>(),
      ),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<SplashViewModel>(
      () => SplashViewModel(Get.find<SplashRepository>()),
    );
  }
}
