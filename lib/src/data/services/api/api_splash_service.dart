import 'package:poke/src/data/services/api/api_service.dart';

/// Servicio de API para la pantalla Splash (config, readiness, etc.).
class ApiSplashService {
  ApiSplashService(ApiService api) : _api = api;
  final ApiService _api;

  ///-| METHODs |-///
  Future<dynamic> getAllPokemons() async {
    final res = await _api.get('/api/v2/pokemon', query: {'limit': 20});
    return res.data;
  }

  Future<dynamic> getPokemonDetail(String name) async {
    final res = await _api.get('/api/v2/pokemon/$name');
    return res.data;
  }
}
