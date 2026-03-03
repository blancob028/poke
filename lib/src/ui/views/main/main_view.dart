import 'package:poke/src/ui/views/favorites/favorites_view.dart';
import 'package:poke/src/ui/views/main/main_view_model.dart';
import 'package:poke/src/ui/views/profile/profile_view.dart';
import 'package:poke/src/ui/views/region/region_view.dart';
import 'package:poke/src/ui/views/home/home_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MainView extends StatelessWidget {
  const MainView({super.key, required this.viewModel});
  final MainViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: viewModel.indexNav,
          children: const [
            HomeView(),
            RegionView(),
            FavoritesView(),
            ProfileView(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: viewModel.indexNav,
          onDestinationSelected: viewModel.onTabTapped,
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.public_outlined),
              selectedIcon: Icon(Icons.public),
              label: 'Región',
            ),
            NavigationDestination(
              icon: Icon(Icons.favorite_border),
              selectedIcon: Icon(Icons.favorite),
              label: 'Favoritos',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }
}
