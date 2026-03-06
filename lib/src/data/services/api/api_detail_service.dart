import 'package:poke/src/data/services/api/api_service.dart';

class ApiDetailService {
  ApiDetailService(ApiService api) : _api = api;
  final ApiService _api;

  ///-| METHODs |-///
  Future<dynamic> getInfoPokemon(String name) async {
    final res = await _api.get('/api/v2/pokemon-species/$name');
    return res.data;
  }
}
