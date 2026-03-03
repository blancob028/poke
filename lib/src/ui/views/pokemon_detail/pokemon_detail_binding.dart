import 'package:poke/src/ui/views/pokemon_detail/pokemon_detail_view_model.dart';
import 'package:poke/src/data/services/api/api_pokemon_detail_service.dart';
import 'package:poke/src/data/repositories/pokemon_detail_repository.dart';
import 'package:poke/src/data/services/api/api_service.dart';
import 'package:get/get.dart';

class PokemonDetailBinding extends Bindings {
  @override
  void dependencies() {
    ///| SERVICES |-///
    Get.lazyPut<ApiPokemonDetailService>(
      () => ApiPokemonDetailService(Get.find<ApiService>()),
    );

    ///| REPOSITORIES |-///
    Get.lazyPut<PokemonDetailRepository>(
      () => PokemonDetailRepository(Get.find<ApiPokemonDetailService>()),
    );

    ///| VIEWMODELS |-///
    Get.lazyPut<PokemonDetailViewModel>(
      () => PokemonDetailViewModel(Get.find<PokemonDetailRepository>()),
    );
  }
}
