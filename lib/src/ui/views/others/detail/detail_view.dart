import 'dart:ui';

import 'package:poke/src/ui/views/others/detail/detail_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/ui/widgets/type_chip_widget.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailView extends StatelessWidget {
  const DetailView({super.key, required this.viewModel});
  final DetailViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: context.width,
        height: context.height,
        child: Obx(() {
          if (viewModel.isLoading) {
            return SafeArea(
              child: Column(
                children: [
                  Container(
                    width: context.width,
                    height: kToolbarHeight * 1.2,
                    padding: .symmetric(horizontal: context.width * 0.06),
                    child: Align(
                      alignment: .centerLeft,
                      child: IconButtonWidget(
                        icon: AppIcon.arrow_left_1,
                        onTap: viewModel.onBack,
                      ),
                    ),
                  ),
                  Expanded(child: Center(child: CircularProgressIndicator())),
                  SizedBox(height: kToolbarHeight * 1.2),
                ],
              ),
            );
          }
          return SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: .only(bottom: context.height * 0.1),
            child: Column(
              children: [
                _BuildHeader(viewModel: viewModel),
                SizedBox(height: context.height * 0.01),
                _BuildContent(viewModel: viewModel),
              ],
            ),
          );
        }),
      ),
    );
  }
}

class _BuildHeader extends StatelessWidget {
  const _BuildHeader({required this.viewModel});
  final DetailViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final rawTypes = viewModel.pokemon["types"];
    final types = rawTypes is List
        ? rawTypes.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final rawFirstType = types.firstWhereOrNull((e) {
      return int.tryParse("${e["slot"] ?? ''}") == 1;
    });
    final firstType = AppUtil.pokeType(context, rawFirstType?["type"]?["name"]);

    final rawSprites = viewModel.pokemon["sprites"];
    final image = rawSprites is Map
        ? rawSprites["front_default"]?.toString() ?? ""
        : "";

    final rawColor = firstType["color"];
    final color = rawColor is Color ? rawColor : null;

    final rawIcon = firstType["icon"];
    final icon = rawIcon is IconData ? rawIcon : null;

    final rawBackground = firstType["background"];
    final background = rawBackground is Color ? rawBackground : null;

    return SizedBox(
      width: context.width,
      height: context.height * 0.4,
      child: Stack(
        children: [
          /// BACKGROUND
          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, -context.height * 0.18),
              child: Transform.scale(
                scale: 1.5,
                child: Container(
                  decoration: BoxDecoration(
                    shape: .circle,
                    color:
                        background ??
                        context.color.onSurface.withValues(alpha: 0.1),
                  ),
                ),
              ),
            ),
          ),

          /// ICON - GRADIENT
          Positioned.fill(
            child: IconWidget(
              icon ?? AppIcon.diamon_2,
              size: context.width * 0.5,
              gradient: LinearGradient(
                begin: .topLeft,
                end: .bottomRight,
                colors: [
                  (color ?? context.color.surface).withValues(alpha: 1.0),
                  (color ?? context.color.surface).withValues(alpha: 0.0),
                ],
              ),
            ),
          ),

          /// IMAGE
          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, context.height * 0.08),
              child: Transform.scale(
                scale: 0.6,
                child: Image.network(
                  image,
                  fit: .cover,
                  errorBuilder: (_, __, ___) => Container(),
                ),
              ),
            ),
          ),

          /// ICON - FAVORITE
          Positioned(
            left: 0,
            right: 0,
            child: SafeArea(
              bottom: false,
              child: Container(
                padding: .symmetric(horizontal: context.width * 0.06),
                constraints: BoxConstraints(minHeight: kToolbarHeight * 1.2),
                child: Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    /// BACK
                    ClipRRect(
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: IconButtonWidget(
                          icon: AppIcon.arrow_left_1,
                          color: context.color.onSurface,
                          background: context.color.surface.withValues(
                            alpha: 0.3,
                          ),
                          onTap: viewModel.onBack,
                        ),
                      ),
                    ),

                    /// FAVORITE
                    ClipRRect(
                      borderRadius: .circular(100),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Obx(() {
                          return IconButtonWidget(
                            icon: AppIcon.heart_2,
                            color: viewModel.isFavorite
                                ? Colors.red
                                : context.color.surface.withValues(alpha: 0.3),
                            background: viewModel.isFavorite
                                ? Colors.red.withValues(alpha: 0.25)
                                : context.color.onSurface.withValues(
                                    alpha: 0.1,
                                  ),
                            border: .all(
                              color: viewModel.isFavorite
                                  ? Colors.red.withValues(alpha: 0.25)
                                  : context.color.onSurface.withValues(
                                      alpha: 0.1,
                                    ),
                            ),
                            onTap: viewModel.onTapFavorite,
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BuildContent extends StatelessWidget {
  const _BuildContent({required this.viewModel});
  final DetailViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final order = viewModel.pokemon["order"]?.toString().padLeft(3, '0') ?? "";
    final height = viewModel.pokemon["height"]?.toString() ?? "";
    final weight = viewModel.pokemon["weight"]?.toString() ?? "";
    final rawSpecies = viewModel.pokemon["species"];
    final species = rawSpecies is Map
        ? rawSpecies["name"]?.toString() ?? ""
        : "";

    final rawTypes = viewModel.pokemon["types"];
    final types = rawTypes is List
        ? rawTypes.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final rawFlavors = viewModel.infoPokemon["flavor_text_entries"];
    final flavors = rawFlavors is List
        ? rawFlavors.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final rawAbilities = viewModel.pokemon["abilities"];
    final abilities = rawAbilities is List
        ? rawAbilities.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final fisrtAbility = abilities.firstWhereOrNull((e) {
      final slot = int.tryParse("${e["slot"] ?? ''}");
      return slot == 1;
    });

    final rawStats = viewModel.pokemon["stats"];
    final stats = rawStats is List
        ? rawStats.whereType<Map<String, dynamic>>().toList()
        : <Map<String, dynamic>>[];

    final rawDescription = flavors.firstWhereOrNull((e) {
      final language = e["language"]?["name"]?.toString() ?? "";
      return language == PlatformDispatcher.instance.locale.languageCode;
    });
    final description = rawDescription?["flavor_text"]?.toString() ?? "";

    return Container(
      width: context.width,
      padding: .symmetric(horizontal: context.width * 0.06),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          /// NAME
          TextWidget(
            viewModel.pokemon["name"]?.toString().capitalizeFirst ?? "",
            fontWeight: .w500,
            color: context.color.onSurface,
            style: context.font.headlineSmall,
          ),

          /// ORDER
          SizedBox(height: context.height * 0.005),
          TextWidget(
            "Nº$order",
            maxLines: 1,
            fontWeight: .w500,
            overflow: .ellipsis,
            style: context.font.bodyLarge,
            color: context.color.onSurface.withValues(alpha: 0.7),
          ),

          if (types.isNotEmpty) ...[
            SizedBox(height: context.height * 0.02),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ...types.map(
                    (item) => TypeChipWidget(
                      data: AppUtil.pokeType(context, item["type"]?["name"]),
                    ),
                  ),
                ],
              ),
            ),
          ],

          /// DESCRIPTION
          SizedBox(height: context.height * 0.02),
          TextWidget(
            description.replaceAll("\n", " "),
            style: context.font.bodyMedium,
            color: context.color.onSurface.withValues(alpha: 0.7),
          ),

          /// DIVIDER
          SizedBox(height: context.height * 0.02),
          Divider(color: context.color.onSurface.withValues(alpha: 0.1)),
          SizedBox(height: context.height * 0.02),

          /// BASE CHIPS
          Row(
            children: [
              Expanded(
                child: _BaseChip(
                  title: context.l10n.weight,
                  value: "$weight kg",
                  icon: AppIcon.diamon_2,
                ),
              ),
              SizedBox(width: context.width * 0.04),
              Expanded(
                child: _BaseChip(
                  title: context.l10n.height,
                  value: "$height m",
                  icon: AppIcon.diamon_2,
                ),
              ),
            ],
          ),

          /// BASE CHIPS 2
          SizedBox(height: context.height * 0.02),
          Row(
            children: [
              Expanded(
                child: _BaseChip(
                  title: context.l10n.species,
                  value: species,
                  icon: AppIcon.diamon_2,
                ),
              ),
              SizedBox(width: context.width * 0.04),
              Expanded(
                child: _BaseChip(
                  title: context.l10n.ability,
                  value:
                      fisrtAbility?["ability"]?["name"]
                          ?.toString()
                          .capitalizeFirst ??
                      "",
                  icon: AppIcon.diamon_2,
                ),
              ),
            ],
          ),

          /// ORDER
          if (stats.isNotEmpty) ...[
            SizedBox(height: context.height * 0.03),
            TextWidget(
              context.l10n.statistics,
              maxLines: 1,
              fontWeight: .w500,
              overflow: .ellipsis,
              style: context.font.bodyLarge,
              color: context.color.onSurface,
            ),

            /// RADAR CHART
            SizedBox(height: context.height * 0.03),
            _BuildRadarChart(stats: stats),
          ],
        ],
      ),
    );
  }
}

class _BaseChip extends StatelessWidget {
  const _BaseChip({
    required this.title,
    required this.value,
    required this.icon,
  });
  final String title, value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            IconWidget(
              icon,
              size: 20,
              color: context.color.onSurface.withValues(alpha: 0.7),
            ),
            SizedBox(width: context.width * 0.02),
            Flexible(
              child: TextWidget(
                title,
                maxLines: 1,
                overflow: .ellipsis,
                style: context.font.bodyMedium,
                color: context.color.onSurface.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
        SizedBox(height: context.height * 0.01),
        Container(
          alignment: .center,
          width: context.width,
          constraints: BoxConstraints(minHeight: 50),
          decoration: BoxDecoration(
            borderRadius: .circular(24),
            color: context.color.onSurface.withValues(alpha: 0.05),
            border: .all(
              color: context.color.onSurface.withValues(alpha: 0.05),
            ),
          ),
          padding: .symmetric(
            horizontal: context.width * 0.02,
            vertical: context.height * 0.005,
          ),
          child: TextWidget(
            value,
            maxLines: 1,
            fontWeight: .w500,
            textAlign: .center,
            overflow: .ellipsis,
            style: context.font.bodyMedium,
            color: context.color.onSurface,
          ),
        ),
      ],
    );
  }
}

class _BuildRadarChart extends StatelessWidget {
  const _BuildRadarChart({required this.stats});
  final List<Map<String, dynamic>> stats;

  @override
  Widget build(BuildContext context) {
    /// TITLES
    final titles = stats.map<String>((x) {
      final rawStat = x["stat"];
      final name = rawStat is Map ? rawStat["name"]?.toString() : null;
      return switch (name?.toLowerCase()) {
        'hp' => 'HP',
        'attack' => 'Atk',
        'defense' => 'Def',
        'special-attack' => 'Sp.Atk',
        'special-defense' => 'Sp.Def',
        'speed' => 'Speed',
        _ => name?.toUpperCase() ?? '',
      };
    }).toList();

    /// BASE STATS
    final values = stats.map<double>((x) {
      return double.tryParse("${x["base_stat"] ?? ''}") ?? 0.0;
    }).toList();

    final fillColor = context.color.primary.withValues(alpha: 0.1);
    final borderColor = context.color.primary.withValues(alpha: 0.5);
    final gridColor = context.color.onSurface.withValues(alpha: 0.15);
    final titleColor = context.color.onSurface.withValues(alpha: 0.8);

    final dataSet = RadarDataSet(
      fillColor: fillColor,
      borderColor: borderColor,
      entryRadius: 3,
      borderWidth: 1,
      dataEntries: values.map((v) => RadarEntry(value: v)).toList(),
    );

    return Column(
      children: [
        /// RADAR CHART
        SizedBox(
          height: context.height * 0.35,
          child: RadarChart(
            RadarChartData(
              tickCount: 2,
              dataSets: [dataSet],
              radarShape: .polygon,
              radarBackgroundColor: context.color.surface,
              borderData: FlBorderData(show: false),
              radarBorderData: BorderSide(color: gridColor, width: 1),
              gridBorderData: BorderSide(color: gridColor, width: .5),
              titleTextStyle: context.font.bodySmall?.copyWith(
                color: titleColor,
                fontWeight: .w500,
              ),
              getTitle: (index, angle) {
                if (index >= 0 && index < titles.length) {
                  return RadarChartTitle(text: titles[index], angle: angle);
                }
                return RadarChartTitle(text: '', angle: angle);
              },
              ticksTextStyle: const TextStyle(color: Colors.transparent),
              tickBorderData: BorderSide(
                color: context.color.onSurface.withValues(alpha: 0.1),
              ),
            ),
            duration: const Duration(milliseconds: 300),
          ),
        ),

        /// Leyendas (nombre + valor)
        SizedBox(height: context.height * 0.04),
        SizedBox(
          width: context.width,
          child: Wrap(
            spacing: context.width * 0.02,
            runSpacing: context.height * 0.01,
            alignment: WrapAlignment.center,
            children: [...stats.map((x) => _RadarLegendItem(data: x))],
          ),
        ),
      ],
    );
  }
}

class _RadarLegendItem extends StatelessWidget {
  const _RadarLegendItem({required this.data});
  final Map<String, dynamic> data;

  @override
  Widget build(BuildContext context) {
    final label = data["stat"]?["name"]?.toString() ?? "";
    final value = data["base_stat"]?.toString() ?? "";

    return Container(
      padding: .symmetric(
        horizontal: context.width * 0.04,
        vertical: context.height * 0.01,
      ),
      decoration: BoxDecoration(
        borderRadius: .circular(16),
        color: context.color.onSurface.withValues(alpha: 0.025),
        border: .all(color: context.color.onSurface.withValues(alpha: 0.1)),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          Row(
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              TextWidget(
                switch (label.toLowerCase()) {
                  'hp' => 'HP',
                  'attack' => 'Atk',
                  'defense' => 'Def',
                  'special-attack' => 'Sp.Atk',
                  'special-defense' => 'Sp.Def',
                  'speed' => 'Speed',
                  _ => label.toUpperCase(),
                },
                fontWeight: .w600,
                style: context.font.bodySmall,
                color: context.color.onSurface,
              ),
              SizedBox(width: context.width * 0.02),
              TextWidget(
                value,
                fontWeight: .w600,
                style: context.font.bodySmall,
                color: context.color.onSurface,
              ),
            ],
          ),
          TextWidget(
            switch (label.toLowerCase()) {
              'hp' => context.l10n.stat_hp,
              'attack' => context.l10n.stat_attack,
              'defense' => context.l10n.stat_defense,
              'special-attack' => context.l10n.stat_special_attack,
              'special-defense' => context.l10n.stat_special_defense,
              'speed' => context.l10n.stat_speed,
              _ => label.toUpperCase(),
            },
            style: context.font.bodySmall,
            color: context.color.onSurface.withValues(alpha: 0.7),
          ),
        ],
      ),
    );
  }
}
