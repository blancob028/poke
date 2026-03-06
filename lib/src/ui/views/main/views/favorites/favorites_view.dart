import 'package:poke/src/ui/views/main/views/favorites/favorites_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/pokemon_card_widget.dart';
import 'package:poke/src/core/constants/app_assets.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key, required this.viewModel});
  final FavoritesViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: context.l10n.favorites),
      body: SafeArea(
        child: SizedBox(
          width: context.width,
          height: context.height,
          child: GetBuilder<FavoritesViewModel>(
            id: "_favorites_",
            builder: (viewModel) {
              final items = viewModel.favorites
                  .map((e) => Map<String, dynamic>.from(e))
                  .toList();

              return CustomScrollView(
                physics: const ClampingScrollPhysics(),
                slivers: [
                  SizedBox(height: context.height * 0.02).sliverBox,
                  if (viewModel.isLoading) ...[
                    Container(
                      alignment: .center,
                      height: context.height * 0.6,
                      child: CircularProgressIndicator(
                        color: context.color.primary,
                      ),
                    ).sliverBox,
                  ] else if (items.isEmpty) ...[
                    _FavoritesEmpty().sliverBox,
                  ] else ...[
                    SliverPadding(
                      padding: .symmetric(horizontal: context.width * 0.06),
                      sliver: SliverList.separated(
                        itemCount: items.length,
                        separatorBuilder: (context, index) {
                          return SizedBox(height: context.height * 0.02);
                        },
                        itemBuilder: (context, index) {
                          return PokemonCardWidget(
                            isFavorite: true,
                            pokemon: items[index],
                            onTap: viewModel.onTapDetail,
                            onFavorite: viewModel.onTapFavorite,
                          );
                        },
                      ),
                    ),
                    SizedBox(height: context.height * 0.1).sliverBox,
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _FavoritesEmpty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: .center,
      constraints: BoxConstraints(minHeight: context.height * 0.6),
      child: SingleChildScrollView(
        padding: .symmetric(horizontal: context.width * 0.06),
        child: Column(
          children: [
            Container(
              alignment: .center,
              constraints: BoxConstraints(minHeight: context.height * 0.3),
              child: Image.asset(AppAssets.notFound, fit: .contain),
            ),
            SizedBox(height: context.height * 0.03),
            TextWidget(
              context.l10n.error_title,
              textAlign: .center,
              fontWeight: .w500,
              color: context.color.onSurface,
              style: context.font.titleLarge,
            ),
            SizedBox(height: context.height * 0.02),
            TextWidget(
              context.l10n.search_empty_message,
              textAlign: .center,
              style: context.font.bodyMedium,
              color: context.color.onSurface,
            ),
            SizedBox(height: context.height * 0.03),
          ],
        ),
      ),
    );
  }
}
