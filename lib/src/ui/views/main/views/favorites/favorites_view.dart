import 'package:poke/src/ui/views/main/views/favorites/favorites_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key, required this.viewModel});
  final FavoritesViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppbarWidget(title: context.l10n.favorites));
  }
}
