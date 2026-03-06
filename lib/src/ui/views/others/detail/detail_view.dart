import 'dart:ui';

import 'package:poke/src/ui/views/others/detail/detail_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/core/utils/app_util.dart';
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              _BuildHeader(viewModel: viewModel),
              // _BuildContent(viewModel: viewModel),
            ],
          ),
        ),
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

    return Container(
      color: Colors.red,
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
