import 'package:poke/src/ui/views/main/views/home/home_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/core/constants/app_assets.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:poke/src/ui/widgets/form_widget.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: AppbarWidget(title: context.l10n.pokedex),
        body: SafeArea(
          child: SizedBox(
            width: context.width,
            height: context.height,
            child: Column(
              children: [
                /// Search
                _BuildSearch(viewModel: viewModel),

                /// List
                Expanded(
                  child: GetBuilder<HomeViewModel>(
                    id: "_pokemons_",
                    builder: (viewModel) {
                      /// Loading
                      if (viewModel.isLoading) {
                        return Center(
                          child: CircularProgressIndicator(
                            color: context.color.primary,
                          ),
                        );
                      }

                      /// Empty
                      final items = viewModel.pokemons;
                      if (items.isEmpty) {
                        return _BuildEmpty(
                          isSearch: viewModel.searchCtrl.text.trim().isNotEmpty,
                        );
                      }

                      return Column(
                        children: [
                          /// List
                          Expanded(
                            child: ListView.separated(
                              itemCount: items.length,
                              padding: .only(
                                top: context.height * 0.02,
                                left: context.width * 0.06,
                                right: context.width * 0.06,
                                bottom: context.height * 0.25,
                              ),
                              separatorBuilder: (context, index) {
                                return SizedBox(height: context.height * 0.02);
                              },
                              itemBuilder: (context, index) {
                                return _PokemonListItem(pokemon: items[index]);
                              },
                            ),
                          ),

                          /// Refresh
                          Obx(() {
                            final isRefreshing = viewModel.isLoadRefreshing;
                            if (!isRefreshing) return Container();
                            return Padding(
                              padding: .symmetric(
                                vertical: context.height * 0.01,
                              ),
                              child: SizedBox(
                                width: 25,
                                height: 25,
                                child: CircularProgressIndicator(
                                  color: context.color.primary,
                                  strokeWidth: 2,
                                ),
                              ),
                            );
                          }),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BuildSearch extends StatelessWidget {
  const _BuildSearch({required this.viewModel});
  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: kToolbarHeight * 1.2,
      alignment: .center,
      padding: .symmetric(horizontal: context.width * 0.06),
      child: Row(
        children: [
          Expanded(
            child: FormWidget(
              controller: viewModel.searchCtrl,
              hint: context.l10n.search_pokemon,
              prefixIcon: IconWidget(
                AppIcon.search,
                color: context.color.onSurface.withValues(alpha: 0.7),
              ),
              onChanged: (value) => viewModel.search(),
            ),
          ),
          SizedBox(width: context.width * 0.04),
          IconButtonWidget(
            width: 55,
            height: 55,
            icon: AppIcon.filter_2,
            background: context.color.surface,
            border: .all(color: context.color.onSurface.withValues(alpha: 0.5)),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _BuildEmpty extends StatelessWidget {
  const _BuildEmpty({required this.isSearch});
  final bool isSearch;

  @override
  Widget build(BuildContext context) {
    return Center(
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
              isSearch
                  ? context.l10n.search_empty_message
                  : context.l10n.error_connection_message,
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

class _PokemonListItem extends StatelessWidget {
  const _PokemonListItem({required this.pokemon});
  final Map<String, dynamic> pokemon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final order = pokemon["order"];
    final orderStr = order != null
        ? "Nº${(order as num).toInt().toString().padLeft(3, '0')}"
        : "Nº---";
    final name = pokemon["name"]?.toString() ?? "";
    final typesRaw = pokemon["types"];
    final types = typesRaw is List
        ? (typesRaw)
              .map(
                (e) => (e is Map && e["type"] is Map)
                    ? (e["type"] as Map)["name"]?.toString() ?? ""
                    : "",
              )
              .where((s) => s.isNotEmpty)
              .toList()
        : <String>[];
    final sprites = pokemon["sprites"];
    final imageUrl = sprites is Map
        ? sprites["front_default"]?.toString()
        : null;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: imageUrl != null && imageUrl.isNotEmpty
                ? Image.network(
                    imageUrl,
                    width: 56,
                    height: 56,
                    fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) => _placeholderImage(theme),
                  )
                : _placeholderImage(theme),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  orderStr,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  name.isNotEmpty
                      ? name.length > 1
                            ? name[0].toUpperCase() + name.substring(1)
                            : name.toUpperCase()
                      : "",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (types.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: types
                        .map(
                          (t) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primaryContainer,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              t.length > 1
                                  ? t[0].toUpperCase() + t.substring(1)
                                  : t.toUpperCase(),
                              style: theme.textTheme.labelSmall,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholderImage(ThemeData theme) {
    return Container(
      width: 56,
      height: 56,
      color: theme.colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.image_not_supported_outlined,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
      ),
    );
  }
}
