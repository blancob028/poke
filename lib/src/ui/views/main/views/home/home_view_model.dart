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
  int _offset = 0;

  ///-| REACT. VARIABLES |-///
  final RxBool _isLoadRefreshing = false.obs;

  @override
  void onInit() {
    super.onInit();
    _searchCtrl = TextEditingController();
  }

  @override
  void onClose() {
    _searchCtrl.dispose();
    super.onClose();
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
      _offset = 0;
      _allPokemons = [];
      _pokemons = [];
      update(["_pokemons_"]);

      final cached = await _repo.getLocalPokemons();
      if (cached.isNotEmpty) {
        _allPokemons = cached.map((e) => Map<String, dynamic>.from(e)).toList();
        _pokemons = cached.map((e) => Map<String, dynamic>.from(e)).toList();
      } else {
        final items = await _repo.getPokemons();
        if (items.isNotEmpty) {
          _allPokemons = items.map((e) {
            return Map<String, dynamic>.from(e);
          }).toList();
          _pokemons = items.map((e) => Map<String, dynamic>.from(e)).toList();
        }
      }
    } catch (_) {
    } finally {
      _isLoading = false;
      update(["_pokemons_"]);
    }
  }

  Future<void> loadMore() async {
    try {
      if (_isLoadRefreshing.value || _isLoading) return;
      _isLoadRefreshing.value = true;
      _offset += 30;

      final items = await _repo.getPokemons(offset: _offset);
      if (items.isNotEmpty) {
        _allPokemons.addAll(items);
        _pokemons.addAll(items);
        update(["_pokemons_"]);
      } else {
        if (_offset >= 30) _offset -= 30;
      }

      await 500.milliseconds.delay();
      _isLoadRefreshing.value = false;
    } catch (_) {
      _isLoadRefreshing.value = false;
    }
  }
}
