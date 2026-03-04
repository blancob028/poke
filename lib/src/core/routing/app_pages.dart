import 'package:poke/src/ui/views/others/welcome/welcome_view_model.dart';
import 'package:poke/src/ui/views/others/welcome/welcome_binding.dart';
import 'package:poke/src/ui/views/others/welcome/welcome_view.dart';
import 'package:poke/src/ui/views/others/splash/splash_view_model.dart';
import 'package:poke/src/ui/views/others/splash/splash_binding.dart';
import 'package:poke/src/ui/views/others/splash/splash_view.dart';
import 'package:poke/src/ui/views/others/detail/detail_view_model.dart';
import 'package:poke/src/ui/views/others/detail/detail_binding.dart';
import 'package:poke/src/ui/views/others/detail/detail_view.dart';
import 'package:poke/src/ui/views/main/views/home/home_view_model.dart';
import 'package:poke/src/ui/views/main/views/home/home_binding.dart';
import 'package:poke/src/ui/views/main/views/home/home_view.dart';
import 'package:poke/src/ui/views/main/views/region/region_view_model.dart';
import 'package:poke/src/ui/views/main/views/region/region_binding.dart';
import 'package:poke/src/ui/views/main/views/region/region_view.dart';
import 'package:poke/src/ui/views/main/views/favorites/favorites_view_model.dart';
import 'package:poke/src/ui/views/main/views/favorites/favorites_binding.dart';
import 'package:poke/src/ui/views/main/views/favorites/favorites_view.dart';
import 'package:poke/src/ui/views/main/views/profile/profile_view_model.dart';
import 'package:poke/src/ui/views/main/views/profile/profile_binding.dart';
import 'package:poke/src/ui/views/main/views/profile/profile_view.dart';
import 'package:poke/src/ui/views/main/main_view_model.dart';
import 'package:poke/src/ui/views/main/main_binding.dart';
import 'package:poke/src/ui/views/main/main_view.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Definición de las pantallas y rutas de la aplicación.
abstract class AppPage {
  static List<GetPage> routes = [
    GetPage(
      name: AppRoute.initial,
      binding: SplashBinding(),
      page: () => SplashView(viewModel: Get.find<SplashViewModel>()),
    ),
    GetPage(
      name: AppRoute.welcome,
      binding: WelcomeBinding(),
      page: () => WelcomeView(viewModel: Get.find<WelcomeViewModel>()),
    ),
    GetPage(
      name: AppRoute.main,
      binding: MainBinding(),
      page: () => MainView(viewModel: Get.find<MainViewModel>()),
    ),
    GetPage(
      name: AppRoute.pokemonDetail,
      binding: DetailBinding(),
      page: () => DetailView(viewModel: Get.find<DetailViewModel>()),
    ),
  ];

  static Route<dynamic> appNav(RouteSettings route) {
    // [popGesture] Evita que el usuario vuelva hacia atras en IOS
    // set the arguments for each nested route
    Get.routing.args = route.arguments;

    return switch (route.name) {
      /// Business
      AppRoute.home => GetPageRoute(
        settings: route,
        popGesture: false,
        routeName: AppRoute.home,
        transition: Transition.noTransition,
        binding: HomeBinding(),
        page: () => HomeView(viewModel: Get.find<HomeViewModel>()),
      ),

      AppRoute.region => GetPageRoute(
        settings: route,
        popGesture: false,
        routeName: AppRoute.region,
        transition: Transition.noTransition,
        binding: RegionBinding(),
        page: () => RegionView(viewModel: Get.find<RegionViewModel>()),
      ),

      AppRoute.favorites => GetPageRoute(
        settings: route,
        popGesture: false,
        routeName: AppRoute.favorites,
        transition: Transition.noTransition,
        binding: FavoritesBinding(),
        page: () => FavoritesView(viewModel: Get.find<FavoritesViewModel>()),
      ),

      AppRoute.profile => GetPageRoute(
        settings: route,
        popGesture: false,
        routeName: AppRoute.profile,
        transition: Transition.noTransition,
        binding: ProfileBinding(),
        page: () => ProfileView(viewModel: Get.find<ProfileViewModel>()),
      ),

      _ => GetPageRoute(
        settings: route,
        popGesture: false,
        routeName: AppRoute.home,
        transition: Transition.noTransition,
        binding: HomeBinding(),
        page: () => HomeView(viewModel: Get.find<HomeViewModel>()),
      ),
    };
  }
}
