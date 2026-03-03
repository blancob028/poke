import 'package:poke/src/data/services/api/api_welcome_service.dart';
import 'package:poke/src/data/repositories/welcome_repository.dart';
import 'package:poke/src/ui/views/welcome/welcome_view_model.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiWelcomeService>(
      () => ApiWelcomeService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<WelcomeRepository>(
      () => WelcomeRepository(Get.find<ApiWelcomeService>()),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<WelcomeViewModel>(
      () => WelcomeViewModel(Get.find<WelcomeRepository>()),
    );
  }
}
