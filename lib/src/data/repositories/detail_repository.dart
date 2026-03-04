import 'package:poke/src/data/services/api/api_detail_service.dart';

class DetailRepository {
  DetailRepository(ApiDetailService api) : _api = api;
  final ApiDetailService _api;

  ///-| METHODs |-///
  Future<Map<String, dynamic>> getPokemon(String name) async {
    try {
      final res = await _api.getPokemon(name);
      return Map<String, dynamic>.from(res);
    } catch (_) {
      return <String, dynamic>{};
    }
  }
}
