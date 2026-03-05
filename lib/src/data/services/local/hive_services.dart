import 'dart:convert';
import 'dart:developer' show log;

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

/// Decodifica JSON en un isolate (función top-level para que sea sendable).
List<Map<String, dynamic>> _decodeJson(dynamic value) {
  return List<Map<String, dynamic>>.from(json.decode(value));
}

/// Codifica la lista a JSON en un isolate (función top-level para que sea sendable).
String _encodeJson(List<Map<String, dynamic>> value) => json.encode(value);

class HiveService extends GetxService {
  late Box _box;

  /// Keys for the box
  static const String _keyAllPokemons = 'all_pokemon';
  static const String _keyShowWelcome = 'show_welcome';
  static const String _keyFavorites = 'favorites';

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
    try {
      final res = _box.get(_keyAllPokemons, defaultValue: null);
      return res != null
          ? await compute<dynamic, List<Map<String, dynamic>>>(_decodeJson, res)
          : <Map<String, dynamic>>[];
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
  }

  /// Guarda la lista de pokémons (encode en isolate).
  Future<void> setAllPokemons(List<Map<String, dynamic>> val) async {
    try {
      final encoded = await compute<List<Map<String, dynamic>>, String>(
        _encodeJson,
        val,
      );
      _box.put(_keyAllPokemons, encoded);
    } catch (_) {}
  }

  /// Lista de pokémons favoritos (decode en isolate).
  Future<List<Map<String, dynamic>>> getFavorites() async {
    try {
      final res = _box.get(_keyFavorites, defaultValue: null);
      return res != null
          ? await compute<dynamic, List<Map<String, dynamic>>>(_decodeJson, res)
          : <Map<String, dynamic>>[];
    } catch (_) {
      return <Map<String, dynamic>>[];
    }
  }

  /// Guarda la lista de favoritos (encode en isolate).
  Future<void> setFavorites(List<Map<String, dynamic>> val) async {
    try {
      final encoded = await compute<List<Map<String, dynamic>>, String>(
        _encodeJson,
        val,
      );
      _box.put(_keyFavorites, encoded);
    } catch (_) {}
  }
}
