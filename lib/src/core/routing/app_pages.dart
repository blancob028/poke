import 'package:poke/src/ui/views/favorites/favorites_view.dart';
import 'package:poke/src/ui/views/profile/profile_view.dart';
import 'package:poke/src/ui/views/region/region_view.dart';
import 'package:poke/src/ui/views/home/home_view.dart';
import 'package:flutter/material.dart';
import 'app_route.dart';

/// Definición de las pantallas y rutas de la aplicación.
abstract class AppPages {
  static Map<String, WidgetBuilder> get routes => {
        AppRoute.home: (_) => const HomeView(),
        AppRoute.region: (_) => const RegionView(),
        AppRoute.favorites: (_) => const FavoritesView(),
        AppRoute.profile: (_) => const ProfileView(),
      };
}
