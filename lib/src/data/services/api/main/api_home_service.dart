import 'package:poke/src/data/services/api/api_service.dart';

class ApiHomeService {
  ApiHomeService(ApiService api) : _api = api;
  final ApiService _api;

  ///-| METHODs |-///
  Future<dynamic> getPokemons({int offset = 0, int limit = 30}) async {
    final res = await _api.get(
      '/api/v2/pokemon',
      query: {'offset': offset, 'limit': limit},
    );
    return res.data;
  }

  Future<dynamic> getPokemonDetail(String name) async {
    final res = await _api.get('/api/v2/pokemon/$name');
    return res.data;
  }
}
