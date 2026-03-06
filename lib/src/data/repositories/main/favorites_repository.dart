import 'package:poke/src/data/services/api/main/api_favorites_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';

class FavoritesRepository {
  FavoritesRepository({
    required HiveService hive,
    required ApiFavoritesService api,
  }) : _hive = hive,
       _api = api;
  final HiveService _hive;
  final ApiFavoritesService _api;

  ///-| METHODs |-///
  Future<List<Map<String, dynamic>>> getLocalFavorites() async {
    return await _hive.getFavorites();
  }

  Future<void> setLocalFavorites(List<Map<String, dynamic>> val) async {
    await _hive.setFavorites(val);
  }
}
