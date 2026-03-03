import 'package:poke/src/core/constants/app_assets.dart';
import 'package:poke/src/data/repositories/welcome_repository.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeViewModel extends GetxController {
  WelcomeViewModel(WelcomeRepository repo) : _repo = repo;
  final WelcomeRepository _repo;

  ///-| CONTROLLERS |-///
  late PageController _pageCtrl;

  ///-| SERVICES |-///

  ///-| VARIABLES |-///
  List<Map<String, dynamic>> _onboarding = [];

  ///-| REACT. VARIABLES |-///
  final RxInt _indexPage = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _pageCtrl = PageController();
    _onboarding = [
      {
        'image': AppAssets.onboarding1,
        'title': null,
        'description': null,
      },
      {
        'image': AppAssets.onboarding2,
        'title': null,
        'description': null,
      },
      {
        'image': AppAssets.onboarding3,
        'title': null,
        'description': null,
      },
    ];
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    _pageCtrl.dispose();
    super.onClose();
  }

  ///-| GETs & SETs |-///
  int get indexPage => _indexPage.value;

  PageController get pageController => _pageCtrl;
  List<Map<String, dynamic>> get onboarding => _onboarding;

  ///-| METHODs |-///
  void onTapNext() async {
    if (_indexPage.value >= _onboarding.length - 1) return _onFinish();
    return _pageCtrl.nextPage(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  void _onFinish() async {
    _repo.showWelcome = false;
    return Get.offNamed(AppRoute.main);
  }

  void onPageChanged(int index) {
    _indexPage.value = index;
  }

  ///-| APIs |-///
}
