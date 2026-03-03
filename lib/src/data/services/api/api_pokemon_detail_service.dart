import 'package:poke/src/data/services/api/api_service.dart';

class ApiPokemonDetailService {
  ApiPokemonDetailService(ApiService api) : _api = api;
  final ApiService _api;

  ///| METHODS |-///
  Future<dynamic> getPokemon(String name) async {
    final res = await _api.get('/api/v2/pokemon/$name');
    return res.data;
  }
}
