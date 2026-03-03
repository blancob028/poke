import 'package:poke/src/data/services/api/api_pokemon_detail_service.dart';

class PokemonDetailRepository {
  PokemonDetailRepository(ApiPokemonDetailService api) : _api = api;
  final ApiPokemonDetailService _api;

  ///| METHODS |-///
  Future<Map<String, dynamic>> getPokemon(String name) async {
    try {
      final res = await _api.getPokemon(name);
      return Map<String, dynamic>.from(res);
    } catch (_) {
      return <String, dynamic>{};
    }
  }
}
