import 'dart:convert';
import 'dart:developer' show log;

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

class HiveService extends GetxService {
  late Box _box;

  /// Keys for the box
  static const String _keyAllPokemons = 'all_pokemons';
  static const String _keyShowWelcome = 'show_welcome';

  Future<HiveService> init() async {
    try {
      await Hive.initFlutter();
      await Hive.openBox("poke_box");
      _box = Hive.box("poke_box");

      log("Initialized", name: "Hive_Service");
    } catch (e) {
      log("Error initializing: $e", name: "Hive_Service");
    }

    return this;
  }

  ///-| GETs & SETs |-///

  bool get showWelcome => _box.get(_keyShowWelcome, defaultValue: true);
  set showWelcome(bool val) => _box.put(_keyShowWelcome, val);

  ///-| METHODs |-///

  /// Lista de todos los primeros 20 pokémons (decode en isolate).
  Future<List<Map<String, dynamic>>> getAllPokemons() async {
    final res = _box.get(_keyAllPokemons, defaultValue: null);
    return compute(_decodeJson, res);
  }

  /// Guarda la lista de pokémons (encode en isolate).
  Future<void> setAllPokemons(List<Map<String, dynamic>> val) async {
    final encoded = await compute(_encodeJson, val);
    _box.put(_keyAllPokemons, encoded);
  }

  /// Decodifica JSON en un isolate (para no bloquear el main thread).
  List<Map<String, dynamic>> _decodeJson(dynamic value) {
    if (value == null) return <Map<String, dynamic>>[];
    return List<Map<String, dynamic>>.from(json.decode(value));
  }

  /// Codifica la lista a JSON en un isolate (para no bloquear el main thread).
  String _encodeJson(List<Map<String, dynamic>> value) => json.encode(value);
}
