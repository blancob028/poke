import 'dart:convert';
import 'dart:developer' show log;

import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:get/get.dart';

class HiveService extends GetxService {
  late Box _box;

  /// Keys for the box
  static const String _keyAllPokemons = 'all_pokemons';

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

  /// Lista de todos los colaboradores en los servicios
  List<Map<String, dynamic>> get allPokemons {
    final res = _box.get(_keyAllPokemons, defaultValue: null);
    return res != null
        ? List<Map<String, dynamic>>.from(json.decode(res))
        : <Map<String, dynamic>>[];
  }

  set allPokemons(List<Map<String, dynamic>> val) {
    _box.put(_keyAllPokemons, json.encode(val));
  }
}
