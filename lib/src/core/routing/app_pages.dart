import 'package:poke/src/ui/views/splash/splash_view_model.dart';
import 'package:poke/src/ui/views/splash/splash_binding.dart';
import 'package:poke/src/ui/views/splash/splash_view.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:get/get.dart';

/// Definición de las pantallas y rutas de la aplicación.
abstract class AppPage {
  static List<GetPage> routes = [
    GetPage(
      name: AppRoute.initial,
      binding: SplashBinding(),
      page: () => SplashView(viewModel: Get.find<SplashViewModel>()),
    ),
    // GetPage(
    //   name: AppRoute.welcome,
    //   binding: WelcomeBinding(),
    //   page: () => WelcomeView(viewModel: Get.find<WelcomeViewModel>()),
    // ),
    // GetPage(
    //   name: AppRoute.pokemonDetail,
    //   binding: PokemonDetailBinding(),
    //   page: () => PokemonDetailView(viewModel: Get.find<PokemonDetailViewModel>()),
    // ),
  ];
}
