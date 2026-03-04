import 'package:poke/src/data/repositories/main/main_repository.dart';
import 'package:poke/src/core/constants/app_global.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:get/get.dart';

class MainViewModel extends GetxController {
  MainViewModel(MainRepository repo) : _repo = repo;
  final MainRepository _repo;

  ///-| CONTROLLERS |-///

  ///-| SERVICES |-///

  ///-| VARIABLES |-///
  List<String> _routes = [];

  ///-| REACT. VARIABLES |-///
  final RxInt _indexNav = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _routes = [
      AppRoute.home,
      AppRoute.region,
      AppRoute.favorites,
      AppRoute.profile,
    ];
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///-| GETs & SETs |-///
  int get indexNav => _indexNav.value;
  List<String> get routes => _routes;

  ///-| METHODs |-///
  void onTabTapped(int index) {
    _indexNav.value = index;
  }

  void onChangeRoute(String route) async {
    final index = _routes.indexWhere((x) => x == route);
    if (index >= 0) _indexNav.value = index;
    return Get.offNamed(route, id: AppGlobal.navMain);
  }

  ///-| APIs |-///
}
