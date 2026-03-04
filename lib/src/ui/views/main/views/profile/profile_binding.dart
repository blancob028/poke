import 'package:poke/src/ui/views/main/views/profile/profile_view_model.dart';
import 'package:poke/src/data/services/api/main/api_profile_service.dart';
import 'package:poke/src/data/repositories/main/profile_repository.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiProfileService>(
      () => ApiProfileService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<ProfileRepository>(
      () => ProfileRepository(api: Get.find<ApiProfileService>()),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<ProfileViewModel>(
      () => ProfileViewModel(Get.find<ProfileRepository>()),
    );
  }
}
