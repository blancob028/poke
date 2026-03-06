import 'package:poke/src/ui/views/others/detail/detail_view_model.dart';
import 'package:poke/src/data/services/api/api_detail_service.dart';
import 'package:poke/src/data/repositories/detail_repository.dart';
import 'package:poke/src/data/services/local/hive_services.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiDetailService>(
      () => ApiDetailService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<DetailRepository>(
      () => DetailRepository(
        api: Get.find<ApiDetailService>(),
        hive: Get.find<HiveService>(),
      ),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<DetailViewModel>(
      () => DetailViewModel(Get.find<DetailRepository>()),
    );
  }
}
