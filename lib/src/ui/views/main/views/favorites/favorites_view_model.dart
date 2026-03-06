import 'package:poke/src/data/repositories/main/favorites_repository.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:get/get.dart';

class FavoritesViewModel extends GetxController {
  FavoritesViewModel(FavoritesRepository repo) : _repo = repo;
  final FavoritesRepository _repo;

  ///-| CONTROLLERS |-///

  ///-| SERVICES |-///

  ///-| VARIABLES |-///
  List<Map<String, dynamic>> _favorites = [];
  bool _isLoading = false;

  ///-| REACT. VARIABLES |-///

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
    _loadFavorites();
  }

  ///-| GETs & SETs |-///
  bool get isLoading => _isLoading;

  List<Map<String, dynamic>> get favorites => _favorites;

  ///-| METHODs |-///
  void onTapDetail(Map<String, dynamic> pokemon) async {
    final res = await Get.toNamed(
      AppRoute.pokemonDetail,
      arguments: {"pokemon": pokemon},
    );

    if (res != null) {
      final refresh = AppUtil.toBool(res["refresh"]) ?? false; 
      if (refresh) _loadFavorites();
    }
  }

  Future<void> onDeleteItem(Map<String, dynamic> pokemon) async {
    try {
      final name = pokemon["name"]?.toString() ?? "";
      if (name.trim().isEmpty) return;

      final index = _favorites.indexWhere((x) {
        return (x["name"]?.toString() ?? "").trim().toLowerCase() ==
            name.trim().toLowerCase();
      });
      if (index >= 0) _favorites.removeAt(index);

      /// Guardar localmente
      _repo.setLocalFavorites(_favorites);
    } catch (_) {
    } finally {
      update(["_favorites_"]);
    }
  }

  ///-| APIs |-///
  Future<void> _loadFavorites() async {
    try {
      _isLoading = true;
      _favorites = [];
      update(["_favorites_"]);

      final items = await _repo.getLocalFavorites();
      _favorites = items.map((e) => Map<String, dynamic>.from(e)).toList();
      await 500.milliseconds.delay();
    } catch (_) {
    } finally {
      _isLoading = false;
      update(["_favorites_"]);
    }
  }
}
