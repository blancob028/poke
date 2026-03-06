import 'package:poke/src/core/constants/app_global.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

abstract class AppEnvironment {
  ///-| APIs |-///
  // static String apiPoke = AppGlobal.PRO
  //     ? dotenv.get("API_PRO")
  //     : dotenv.get("API_DEV");
  static String apiPoke = "https://pokeapi.co";
}
