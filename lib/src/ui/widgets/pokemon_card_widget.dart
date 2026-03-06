import 'dart:ui';

import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:poke/src/core/utils/app_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Tarjeta de pokémon reutilizable (orden, nombre, tipos, imagen, favorito).
class PokemonCardWidget extends StatelessWidget {
  const PokemonCardWidget({
    super.key,
    required this.isFavorite,
    required this.pokemon,
    this.onTap,
    this.onFavorite,
  });
  final bool isFavorite;
  final Map<String, dynamic> pokemon;
  final ValueChanged<Map<String, dynamic>>? onTap;
  final ValueChanged<Map<String, dynamic>>? onFavorite;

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
                    TextWidget(
                      "Nº$order",
                      maxLines: 1,
                      fontWeight: .w500,
                      overflow: .ellipsis,
                      style: context.font.bodySmall,
                      color: context.color.onSurface.withValues(alpha: 0.7),
                    ),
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
                    if (types.isNotEmpty) ...[
                      SizedBox(height: context.height * 0.01),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            ...types.map(
                              (item) => _PokeTypeChip(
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
                    if (onFavorite != null) ...[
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
                                  : context.color.surface.withValues(
                                      alpha: 0.3,
                                    ),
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

class _PokeTypeChip extends StatelessWidget {
  const _PokeTypeChip({required this.data});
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
