import 'package:poke/src/data/repositories/splash_repository.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:get/get.dart';

class SplashViewModel extends GetxController {
  SplashViewModel(SplashRepository repo) : _repo = repo;
  final SplashRepository _repo;

  ///-| CONTROLLERS |-///

  ///-| SERVICES |-///

  ///-| VARIABLES |-///

  ///-| REACT. VARIABLES |-///

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _loadData();
  }

  ///-| GETs & SETs |-///

  ///-| METHODs |-///

  void _loadData() async {
    _repo.getAllPokemons();
    await 1.delay();

    /// Go to main
    if (!_repo.showWelcome) return Get.offAllNamed(AppRoute.main);

    /// Go to welcome
    return Get.offAllNamed(AppRoute.welcome);
  }

  ///-| APIs |-///
}
