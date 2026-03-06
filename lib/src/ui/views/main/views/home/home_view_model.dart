import 'package:poke/src/data/repositories/main/home_repository.dart';
import 'package:poke/src/ui/widgets/filter_sheet_widget.dart';
import 'package:poke/src/ui/views/main/main_view_model.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:flutter/scheduler.dart';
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
  List<Map<String, dynamic>> _favorites = [];
  List<String> _filterTypes = [];
  bool _isLoading = false;
  int _offset = 0;

  ///-| REACT. VARIABLES |-///
  final RxBool _isLoadRefreshing = false.obs;

  @override
  void onInit() {
    super.onInit();
    _searchCtrl = TextEditingController();
    _listenRoute();
  }

  @override
  void onClose() {
    _searchCtrl.dispose();
    super.onClose();
  }

  @override
  void onReady() {
    super.onReady();
    _loadData();
  }

  ///-| GETs & SETs |-///
  bool get isLoading => _isLoading;
  bool get isLoadRefreshing => _isLoadRefreshing.value;

  TextEditingController get searchCtrl => _searchCtrl;
  List<Map<String, dynamic>> get pokemons => _pokemons;
  List<String> get filterTypes => _filterTypes;

  ///-| METHODs |-///
  void _listenRoute() {
    try {
      final mainViewModel = Get.find<MainViewModel>();
      mainViewModel.streamRoute.listen((route) {
        if (route == AppRoute.home) _loadData();
      });
    } catch (_) {}
  }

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

  void onTapFilter() async {
    return Get.bottomSheet(
      FilterSheetWidget(
        selectedTypes: _filterTypes,
        onTypes: (types) {
          Get.back(); // Cerrar el sheet
          if (types.isEmpty) return;
          return SchedulerBinding.instance.addPostFrameCallback((_) {
            _filterTypes = types;
            update(["_pokemons_"]);
          });
        },
      ),
      isScrollControlled: true,
    );
  }

  void onTapClearFilters() {
    _filterTypes = [];
    update(["_pokemons_"]);
  }

  void onTapDetail(Map<String, dynamic> pokemon) async {
    final res = await Get.toNamed(
      AppRoute.pokemonDetail,
      arguments: {"pokemon": pokemon},
    );

    if (res != null) {
      final refresh = AppUtil.toBool(res["refresh"]) ?? false; 
      if (refresh) _loadData();
    }
  }

  bool isFavorite(Map<String, dynamic> pokemon) {
    try {
      final name = pokemon["name"]?.toString() ?? "";
      if (name.trim().isEmpty) return false;

      return _favorites.any((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });
    } catch (_) {
      return false;
    }
  }

  Future<void> onTapFavorite(Map<String, dynamic> pokemon) async {
    try {
      final name = pokemon["name"]?.toString() ?? "";
      if (name.trim().isEmpty) return;

      final index = _favorites.indexWhere((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });
      if (index >= 0) {
        _favorites.removeAt(index);
      } else {
        _favorites.add(Map<String, dynamic>.from(pokemon));
      }

      /// Guardar localmente
      _repo.setLocalFavorites(_favorites);
    } catch (_) {
    } finally {
      update(["_pokemons_"]);
    }
  }

  ///-| APIs |-///
  Future<void> _loadData() async {
    try {
      if (_isLoading) return;
      _isLoading = true;
      _offset = 0;
      _allPokemons = [];
      _pokemons = [];
      _favorites = [];
      update(["_pokemons_"]);

      await Future.wait([_loadPokemons(), _loadFavorites()]);
    } catch (_) {
    } finally {
      _isLoading = false;
      update(["_pokemons_"]);
    }
  }

  Future<void> _loadPokemons() async {
    try {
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
    } catch (_) {}
  }

  Future<void> _loadFavorites() async {
    try {
      final items = await _repo.getLocalFavorites();
      _favorites = items.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {}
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
