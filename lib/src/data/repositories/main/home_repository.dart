import 'package:poke/src/data/services/api/main/api_home_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';

class HomeRepository {
  HomeRepository({required ApiHomeService api, required HiveService hive})
    : _api = api,
      _hive = hive;
  final ApiHomeService _api;
  final HiveService _hive;

  ///-| METHODs |-///
  Future<List<Map<String, dynamic>>> getLocalPokemons() async {
    return await _hive.getAllPokemons();
  }

  Future<List<Map<String, dynamic>>> getLocalFavorites() async {
    return await _hive.getFavorites();
  }

  Future<void> setLocalFavorites(List<Map<String, dynamic>> val) async {
    return await _hive.setFavorites(val);
  }

  Future<List<Map<String, dynamic>>> getPokemons({int offset = 0}) async {
    try {
      final res = await _api.getPokemons(offset: offset);

      final rawResults = res['results'];
      final results = rawResults is List
          ? rawResults.whereType<Map<String, dynamic>>().toList()
          : <Map<String, dynamic>>[];

      if (results.isEmpty) return <Map<String, dynamic>>[];
      final allNames = results
          .map<String?>((e) => e['name']?.toString())
          .whereType<String>()
          .toList();

      final details = await Future.wait(
        allNames.map((name) => _api.getPokemonDetail(name)).toList(),
      );

      final items = details.whereType<Map<String, dynamic>>().toList();
      if (items.isNotEmpty && offset == 0) await _hive.setAllPokemons(items);
      return items;
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
  }
}
