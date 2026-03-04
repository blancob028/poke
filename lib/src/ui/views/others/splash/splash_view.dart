import 'package:poke/src/ui/views/others/splash/splash_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/poke_loader_widget.dart';
import 'package:flutter/material.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key, required this.viewModel});
  final SplashViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.color.surface,
      body: Center(
        child: PokeLoaderWidget(),
      ),
    );
  }
}
