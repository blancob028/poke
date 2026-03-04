import 'package:poke/src/data/repositories/main/home_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeViewModel extends GetxController {
  HomeViewModel(HomeRepository repo) : _repo = repo;
  final HomeRepository _repo;

  ///-| CONTROLLERS |-///
  late TextEditingController _searchCtrl;

  ///-| SERVICES |-///

  ///-| VARIABLES |-///

  ///-| REACT. VARIABLES |-///

  @override
  void onInit() {
    super.onInit();
    _searchCtrl = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
  }

  ///-| GETs & SETs |-///
  TextEditingController get searchCtrl => _searchCtrl;

  ///-| METHODs |-///

  ///-| APIs |-///
}
