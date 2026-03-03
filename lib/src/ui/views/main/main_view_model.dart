import 'package:poke/src/data/repositories/main_repository.dart';
import 'package:get/get.dart';

class MainViewModel extends GetxController {
  MainViewModel(MainRepository repo) : _repo = repo;
  final MainRepository _repo;

  ///-| CONTROLLERS |-///

  ///-| SERVICES |-///

  ///-| VARIABLES |-///

  ///-| REACT. VARIABLES |-///
  final RxInt _indexNav = 0.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///-| GETs & SETs |-///
  int get indexNav => _indexNav.value;

  ///-| METHODs |-///
  void onTabTapped(int index) {
    _indexNav.value = index;
  }

  ///-| APIs |-///
}
