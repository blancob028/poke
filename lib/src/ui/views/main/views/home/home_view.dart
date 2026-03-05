import 'dart:ui';

import 'package:poke/src/ui/views/main/views/home/home_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/ui/widgets/text_button_widget.dart';
import 'package:poke/src/core/constants/app_assets.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:poke/src/ui/widgets/form_widget.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Umbral en píxeles de scroll hacia abajo para mostrar el FAB "ir arriba".
const double _kFabScrollThreshold = 300.0;

/// Umbral en píxeles antes del final para disparar carga de más pokémons.
const double _kLoadMoreThreshold = 200.0;

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.viewModel});
  final HomeViewModel viewModel;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late ScrollController _scrollCtrl;
  late ValueNotifier<bool> _showFab;

  @override
  void initState() {
    super.initState();
    _scrollCtrl = ScrollController();
    _showFab = ValueNotifier<bool>(false);
    _scrollCtrl.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    _showFab.dispose();
    super.dispose();
  }

  void _onScroll() {
    try {
      if (!_scrollCtrl.hasClients) return;
      final position = _scrollCtrl.position;

      final showFab = position.pixels >= _kFabScrollThreshold;
      if (_showFab.value != showFab) _showFab.value = showFab;

      if (position.pixels >= position.maxScrollExtent - _kLoadMoreThreshold) {
        widget.viewModel.loadMore();
      }
    } catch (_) {}
  }

  void _scrollToTop() {
    try {
      if (!_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        0,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
      );
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
            child: Scaffold(
              appBar: AppbarWidget(title: context.l10n.pokedex),
              body: SafeArea(
                child: SizedBox(
                  width: context.width,
                  height: context.height,
                  child: GetBuilder<HomeViewModel>(
                    id: "_pokemons_",
                    builder: (viewModel) {
                      var items = viewModel.pokemons.map((e) {
                        return Map<String, dynamic>.from(e);
                      }).toList();
                      final filterTypes = viewModel.filterTypes;

                      /// Filtrar items por tipos
                      if (filterTypes.isNotEmpty) {
                        items = items.where((poke) {
                          final rawTypes = poke["types"];
                          final types = rawTypes is List
                              ? rawTypes
                                    .whereType<Map<String, dynamic>>()
                                    .toList()
                              : <Map<String, dynamic>>[];
                          return types.any(
                            (x) => filterTypes.contains("${x["type"]?["name"]}"),
                          );
                        }).toList();
                      }

                      return CustomScrollView(
                        controller: _scrollCtrl,
                        physics: const ClampingScrollPhysics(),
                        slivers: [
                          /// Search
                          SizedBox(height: context.height * 0.01).sliverBox,
                          SliverPersistentHeader(
                            pinned: true,
                            delegate: _BuildSearch(viewModel: viewModel),
                          ),

                          /// Filter
                          if (filterTypes.isNotEmpty) ...[
                            SizedBox(height: context.height * 0.005).sliverBox,
                            SliverPadding(
                              padding: .symmetric(
                                horizontal: context.width * 0.06,
                              ),
                              sliver: Row(
                                children: [
                                  Expanded(
                                    child: TextWidget(
                                      context.l10n.results_count(items.length),
                                      style: context.font.bodyMedium,
                                      color: context.color.onSurface.withValues(
                                        alpha: 0.7,
                                      ),
                                    ),
                                  ),
                                  TextButtonWidget(
                                    padding: .zero,
                                    alignment: .center,
                                    constraints: BoxConstraints(minHeight: 45),
                                    text: context.l10n.clear_filters,
                                    color: context.color.primary,
                                    background: context.color.surface,
                                    style: context.font.bodyMedium?.copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                                    onTap: viewModel.onTapClearFilters,
                                  ),
                                ],
                              ).sliverBox,
                            ),
                          ],

                          /// Loading
                          SizedBox(height: context.height * 0.03).sliverBox,
                          if (viewModel.isLoading) ...[
                            Container(
                              alignment: .center,
                              height: context.height * 0.5,
                              child: CircularProgressIndicator(
                                color: context.color.primary,
                              ),
                            ).sliverBox,
                          ] else if (items.isEmpty) ...[
                            _BuildEmpty(
                              isSearch: viewModel.searchCtrl.text
                                  .trim()
                                  .isNotEmpty,
                            ).sliverBox,
                          ] else ...[
                            /// List
                            SliverPadding(
                              padding: .symmetric(
                                horizontal: context.width * 0.06,
                              ),
                              sliver: SliverList.separated(
                                itemCount: items.length,
                                separatorBuilder: (context, index) {
                                  return SizedBox(
                                    height: context.height * 0.02,
                                  );
                                },
                                itemBuilder: (context, index) {
                                  return _PokemonCard(
                                    isFavorite: viewModel.isFavorite(
                                      items[index],
                                    ),
                                    pokemon: items[index],
                                    onTap: viewModel.onTapDetail,
                                    onFavorite: viewModel.onTapFavorite,
                                  );
                                },
                              ),
                            ),

                            /// Loading More
                            SizedBox(height: context.height * 0.1).sliverBox,
                            Obx(() {
                              final isRefreshing = viewModel.isLoadRefreshing;
                              return Visibility.maintain(
                                visible: isRefreshing,
                                child: Padding(
                                  padding: .symmetric(
                                    vertical: context.height * 0.01,
                                  ),
                                  child: Container(
                                    width: 50,
                                    height: 50,
                                    alignment: .center,
                                    child: CircularProgressIndicator(
                                      color: context.color.primary,
                                      strokeWidth: 2,
                                    ),
                                  ),
                                ),
                              );
                            }).sliverBox,
                            SizedBox(height: context.height * 0.01).sliverBox,
                          ],
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),

        /// Floating action button
        Positioned(
          right: context.width * .06,
          bottom: context.height * .025,
          child: ValueListenableBuilder<bool>(
            valueListenable: _showFab,
            builder: (context, showFab, child) {
              return showFab ? child ?? const SizedBox() : const SizedBox();
            },
            child: IconButtonWidget(
              icon: AppIcon.arrow_up_1,
              color: context.color.onPrimary,
              background: context.color.primary,
              onTap: _scrollToTop,
            ),
          ),
        ),
      ],
    );
  }
}

class _BuildSearch extends SliverPersistentHeaderDelegate {
  const _BuildSearch({required this.viewModel});
  final HomeViewModel viewModel;

  @override
  double get maxExtent => kToolbarHeight * 1.2;

  @override
  double get minExtent => kToolbarHeight * 1.2;

  @override
  bool shouldRebuild(oldDelegate) => true;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      height: maxExtent,
      alignment: .center,
      color: context.color.surface,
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
            onTap: viewModel.onTapFilter,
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
    return Container(
      alignment: .center,
      constraints: BoxConstraints(minHeight: context.height * 0.5),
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

class _PokemonCard extends StatelessWidget {
  const _PokemonCard({
    required this.isFavorite,
    required this.pokemon,
    this.onTap,
    this.onFavorite,
  });
  final bool isFavorite;
  final Map<String, dynamic> pokemon;
  final ValueChanged<Map<String, dynamic>>? onTap, onFavorite;

  @override
  Widget build(BuildContext context) {
    final order = pokemon["order"]?.toString().padLeft(3, '0') ?? "";
    final name = pokemon["name"]?.toString() ?? "";

    final rawTypes = pokemon["types"];
    final types = rawTypes is List
        ? rawTypes.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final rawFirstType = types.firstWhereOrNull((e) {
      return int.tryParse("${e["slot"] ?? ''}") == 1;
    });
    final firstType = AppUtil.pokeType(context, rawFirstType?["type"]?["name"]);

    final rawSprites = pokemon["sprites"];
    final image = rawSprites is Map
        ? rawSprites["front_default"]?.toString() ?? ""
        : "";

    final rawColor = firstType["color"];
    final color = rawColor is Color ? rawColor : null;

    final rawIcon = firstType["icon"];
    final icon = rawIcon is IconData ? rawIcon : null;

    final rawBackground = firstType["background"];
    final background = rawBackground is Color ? rawBackground : null;

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        return onTap?.call(pokemon);
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: .circular(16),
          color: background?.withValues(alpha: 0.5) ?? context.color.surface,
          border: .all(
            color:
                background?.withValues(alpha: 0.25) ??
                context.color.onSurface.withValues(alpha: 0.1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: Padding(
                padding: .only(
                  left: context.width * 0.03,
                  top: context.height * 0.005,
                  bottom: context.height * 0.005,
                ),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    /// Order
                    TextWidget(
                      "Nº$order",
                      maxLines: 1,
                      fontWeight: .w500,
                      overflow: .ellipsis,
                      style: context.font.bodySmall,
                      color: context.color.onSurface.withValues(alpha: 0.7),
                    ),

                    /// Name
                    SizedBox(height: context.height * 0.005),
                    TextWidget(
                      name.capitalizeFirst ?? "",
                      maxLines: 1,
                      fontWeight: .w600,
                      textAlign: .start,
                      overflow: .ellipsis,
                      color: context.color.onSurface,
                      style: context.font.titleMedium,
                    ),

                    /// Types
                    if (types.isNotEmpty) ...[
                      SizedBox(height: context.height * 0.01),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ...types.map(
                              (item) => _BaseType(
                                data: AppUtil.pokeType(
                                  context,
                                  item["type"]?["name"],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: .circular(16),
                  color:
                      background ??
                      context.color.onSurface.withValues(alpha: 0.1),
                ),
                child: Stack(
                  alignment: .center,
                  children: [
                    Positioned.fill(
                      child: IconWidget(
                        icon ?? AppIcon.diamon_2,
                        size: 90,
                        gradient: LinearGradient(
                          begin: .topLeft,
                          end: .bottomRight,
                          colors: [
                            (color ?? context.color.surface).withValues(
                              alpha: 1.0,
                            ),
                            (color ?? context.color.surface).withValues(
                              alpha: 0.0,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: Center(
                        child: Image.network(
                          image,
                          width: 85,
                          height: 85,
                          fit: .contain,
                          errorBuilder: (_, __, ___) => Container(),
                        ),
                      ),
                    ),

                    Positioned(
                      top: context.height * 0.005,
                      right: context.width * 0.01,
                      child: ClipRRect(
                        borderRadius: .circular(100),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: IconButtonWidget(
                            icon: AppIcon.heart_2,
                            size: 20,
                            width: 30,
                            height: 30,
                            color: isFavorite
                                ? Colors.red
                                : context.color.surface.withValues(alpha: 0.3),
                            background: isFavorite
                                ? Colors.red.withValues(alpha: 0.25)
                                : context.color.onSurface.withValues(
                                    alpha: 0.1,
                                  ),
                            border: .all(
                              color: isFavorite
                                  ? Colors.red.withValues(alpha: 0.25)
                                  : context.color.onSurface.withValues(
                                      alpha: 0.1,
                                    ),
                            ),
                            onTap: () => onFavorite?.call(pokemon),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BaseType extends StatelessWidget {
  const _BaseType({required this.data});
  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final name = data["name"]?.toString() ?? "";

    final rawColor = data["color"];
    final color = rawColor is Color ? rawColor : null;

    final rawIcon = data["icon"];
    final icon = rawIcon is IconData ? rawIcon : null;

    final rawBackground = data["background"];
    final background = rawBackground is Color ? rawBackground : null;

    return Container(
      constraints: BoxConstraints(minHeight: 25),
      margin: .only(right: context.width * 0.02),
      padding: .only(
        left: context.width * 0.01,
        right: context.width * 0.03,
        top: context.height * 0.005,
        bottom: context.height * 0.005,
      ),
      decoration: BoxDecoration(
        borderRadius: .circular(100),
        color: background ?? context.color.onSurface.withValues(alpha: 0.1),
      ),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: .center,
            decoration: BoxDecoration(
              shape: .circle,
              color: color ?? context.color.onSurface.withValues(alpha: 0.5),
            ),
            child: IconWidget(
              icon ?? AppIcon.diamon_2,
              size: 15,
              color:
                  background ?? context.color.onSurface.withValues(alpha: 0.1),
            ),
          ),
          SizedBox(width: context.width * 0.01),
          TextWidget(
            name,
            fontWeight: .w500,
            style: context.font.bodySmall,
            color: color ?? context.color.onSurface.withValues(alpha: 0.5),
          ),
        ],
      ),
    );
  }
}
