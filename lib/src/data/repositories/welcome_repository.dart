import 'package:poke/src/data/services/api/api_welcome_service.dart';
import 'package:poke/src/data/services/local/hive_services.dart';

/// Repositorio de la pantalla Welcome.
class WelcomeRepository {
  WelcomeRepository({required ApiWelcomeService api, required HiveService hive})
    : _api = api,
      _hive = hive;
  final ApiWelcomeService _api;
  final HiveService _hive;

  ///-| GETs & SETs |-///
  set showWelcome(bool val) => _hive.showWelcome = val;

  ///-| METHODs |-///
}
