import 'package:poke/src/data/services/api/api_splash_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';

/// Repositorio de la pantalla Splash. Orquesta datos y lógica de inicio.
class SplashRepository {
  SplashRepository({required ApiSplashService api, required HiveService hive})
    : _api = api,
      _hive = hive;
  final HiveService _hive;
  final ApiSplashService _api;

  ///| GETs & SETs |-///
  bool get showWelcome => _hive.showWelcome;
  set showWelcome(bool val) => _hive.showWelcome = val;

  ///-| METHODs |-///
  Future<List<Map<String, dynamic>>> getAllPokemons() async {
    try {
      final res = await _api.getAllPokemons();

      final rawItems = res['results'];
      final items = rawItems is List
          ? rawItems.whereType<Map<String, dynamic>>().toList()
          : <Map<String, dynamic>>[];

      if (items.isEmpty) return <Map<String, dynamic>>[];
      final allNames = items
          .map<String?>((e) => e['name']?.toString())
          .whereType<String>()
          .toList();

      final details = await Future.wait(
        allNames.map((name) => _api.getPokemonDetail(name)).toList(),
      );

      final onlyDetails = details.whereType<Map<String, dynamic>>().toList();
      if (onlyDetails.isNotEmpty) _hive.allPokemons = onlyDetails;
      return onlyDetails;
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
  }
}
