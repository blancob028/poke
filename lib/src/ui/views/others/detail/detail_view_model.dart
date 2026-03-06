import 'package:poke/src/data/repositories/detail_repository.dart';
import 'package:get/get.dart';

class DetailViewModel extends GetxController {
  DetailViewModel(DetailRepository repo) : _repo = repo;
  final DetailRepository _repo;

  ///-| CONTROLLERS |-///

  ///-| SERVICES |-///

  ///-| VARIABLES |-///
  late Map<String, dynamic> _pokemon;
  Map<String, dynamic> _infoPokemon = {};
  List<Map<String, dynamic>> _favorites = [];
  bool _refresh = false;

  ///-| REACT. VARIABLES |-///
  final RxBool _isLoading = false.obs, _isFavorite = false.obs;

  @override
  void onInit() {
    super.onInit();

    final args = Get.arguments;
    if (args != null) {
      _pokemon = Map<String, dynamic>.from(args["pokemon"]);
    }
  }

  @override
  void onReady() {
    super.onReady();
    _loadData();
  }

  ///-| GETs & SETs |-///
  bool get isLoading => _isLoading.value;
  bool get isFavorite => _isFavorite.value;

  Map<String, dynamic> get pokemon => _pokemon;
  Map<String, dynamic> get infoPokemon => _infoPokemon;

  ///-| METHODs |-///
  void onBack() => Get.back(result: {"refresh": _refresh});

  Future<void> onTapFavorite() async {
    try {
      final name = _pokemon["name"]?.toString() ?? "";
      if (name.trim().isEmpty) return;

      final index = _favorites.indexWhere((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });
      if (index >= 0) {
        _favorites.removeAt(index);
      } else {
        _favorites.add(Map<String, dynamic>.from(_pokemon));
      }

      /// Macrcar como favorito
      _isFavorite.value = _favorites.any((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });

      ///
      _refresh = true;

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
      if (_isLoading.value) return;
      _isLoading.value = true;

      await Future.wait([_loadInfoPokemon(), _loadFavorites()]);
    } catch (_) {
    } finally {
      _isLoading.value = false;
    }
  }

  Future<void> _loadInfoPokemon() async {
    try {
      _infoPokemon = await _repo.getInfoPokemon(_pokemon["name"]);
    } catch (_) {}
  }

  Future<void> _loadFavorites() async {
    try {
      final items = await _repo.getLocalFavorites();
      _favorites = items.map((e) => Map<String, dynamic>.from(e)).toList();

      final name = _pokemon["name"]?.toString() ?? "";
      if (name.trim().isEmpty) return;

      _isFavorite.value = _favorites.any((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });
    } catch (_) {}
  }
}
