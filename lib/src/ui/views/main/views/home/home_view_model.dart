import 'package:poke/src/data/repositories/main/home_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeViewModel extends GetxController {
  HomeViewModel(HomeRepository repo) : _repo = repo;
  final HomeRepository _repo;

  ///-| CONTROLLERS |-///
  late TextEditingController _searchCtrl;

  ///-| SERVICES |-///

  ///-| VARIABLES |-///
  List<Map<String, dynamic>> _allPokemons = [], _pokemons = [];
  bool _isLoading = false;

  ///-| REACT. VARIABLES |-///
  final RxBool _isLoadRefreshing = false.obs;

  @override
  void onInit() {
    super.onInit();
    _searchCtrl = TextEditingController();
  }

  @override
  void onReady() {
    super.onReady();
    _loadPokemons();
  }

  ///-| GETs & SETs |-///
  bool get isLoading => _isLoading;
  bool get isLoadRefreshing => _isLoadRefreshing.value;

  TextEditingController get searchCtrl => _searchCtrl;
  List<Map<String, dynamic>> get pokemons => _pokemons;

  ///-| METHODs |-///
  void search() {
    try {
      List<Map<String, dynamic>> results = [];
      String query = _searchCtrl.text.toLowerCase().trim();

      if (query.isEmpty) {
        results = _allPokemons;
      } else {
        results = _allPokemons.where((x) {
          final name = x["name"]?.toString().toLowerCase().trim() ?? "";
          return name.startsWith(query) || name.contains(query);
        }).toList();
      }

      _pokemons = results.map((x) => Map<String, dynamic>.from(x)).toList();
    } catch (_) {
    } finally {
      update(["_pokemons_"]);
    }
  }

  ///-| APIs |-///
  Future<void> _loadPokemons() async {
    try {
      if (_isLoading) return;
      _isLoading = true;
      _allPokemons = [];
      _pokemons = [];
      update(["_pokemons_"]);

      final cached = await _repo.getLocalPokemons();
      if (cached.isNotEmpty) {
        _allPokemons = cached.map((e) => Map<String, dynamic>.from(e)).toList();
        _pokemons = cached.map((e) => Map<String, dynamic>.from(e)).toList();
        await 1.delay();
      } else {
        final items = await _repo.getPokemons();
        if (items.isNotEmpty) {
          _allPokemons = items.map((e) {
            return Map<String, dynamic>.from(e);
          }).toList();
          _pokemons = items.map((e) => Map<String, dynamic>.from(e)).toList();
        }
      }
    } catch (e) {
      print("Error loading pokemons: $e");
    } finally {
      _isLoading = false;
      update(["_pokemons_"]);
    }
  }
}
