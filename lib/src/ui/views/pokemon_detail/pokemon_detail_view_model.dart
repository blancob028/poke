import 'package:poke/src/data/repositories/pokemon_detail_repository.dart';
import 'package:get/get.dart';

class PokemonDetailViewModel extends GetxController {
  PokemonDetailViewModel(PokemonDetailRepository repo) : _repo = repo;
  final PokemonDetailRepository _repo;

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
  }

  ///-| GETs & SETs |-///

  ///-| METHODs |-///

  ///-| APIs |-///
}