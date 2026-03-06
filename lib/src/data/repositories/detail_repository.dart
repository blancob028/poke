import 'package:poke/src/data/services/api/api_detail_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';

class DetailRepository {
  DetailRepository({required ApiDetailService api, required HiveService hive})
    : _api = api,
      _hive = hive;
  final ApiDetailService _api;
  final HiveService _hive;

  ///-| METHODs |-///
  Future<List<Map<String, dynamic>>> getLocalFavorites() async {
    return await _hive.getFavorites();
  }

  Future<void> setLocalFavorites(List<Map<String, dynamic>> val) async {
    return await _hive.setFavorites(val);
  }

  Future<Map<String, dynamic>> getInfoPokemon(String name) async {
    try {
      final res = await _api.getInfoPokemon(name);
      return Map<String, dynamic>.from(res);
    } catch (_) {
      return <String, dynamic>{};
    }
  }
}
