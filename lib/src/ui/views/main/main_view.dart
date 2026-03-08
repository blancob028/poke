import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/views/main/main_view_model.dart';
import 'package:poke/src/core/constants/app_global.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/core/routing/app_pages.dart';
import 'package:poke/src/core/routing/app_route.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MainView extends StatelessWidget {
  const MainView({super.key, required this.viewModel});
  final MainViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Navigator(
        key: Get.nestedKey(AppGlobal.navMain),
        initialRoute: AppRoute.home,
        onGenerateRoute: AppPage.appNav,
      ),
      bottomNavigationBar: Obx(() {
        return _BuildBottomNavigationBar(
          index: viewModel.indexNav,
          onChangeRoute: viewModel.onChangeRoute,
          items: [
            ...viewModel.routes.map(
              (route) => {
                'route': route,
                'icon': switch (route) {
                  AppRoute.home => AppIcon.home_2,
                  AppRoute.region => AppIcon.world_3,
                  AppRoute.favorites => AppIcon.heart_2,
                  AppRoute.profile => AppIcon.user_5,
                  _ => Icons.home_outlined,
                },
                'label': switch (route) {
                  AppRoute.home => context.l10n.pokedex,
                  AppRoute.region => context.l10n.regions,
                  AppRoute.favorites => context.l10n.favorites,
                  AppRoute.profile => context.l10n.profile,
                  _ => '',
                },
              },
            ),
          ],
        );
      }),
    );
  }
}

class _BuildBottomNavigationBar extends StatelessWidget {
  const _BuildBottomNavigationBar({
    required this.index,
    required this.items,
    this.onChangeRoute,
  });
  final int index;
  final List<Map<String, dynamic>> items;
  final ValueChanged<String>? onChangeRoute;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: .circular(24),
        color: context.color.surface,
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: Offset(0, -2),
            color: context.color.onSurface.withValues(alpha: .1),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: SingleChildScrollView(
            scrollDirection: .horizontal,
            physics: const BouncingScrollPhysics(),
            child: SizedBox(
              width: context.width,
              child: Row(
                mainAxisAlignment: .spaceEvenly,
                children: [
                  ...List.generate(items.length, (i) {
                    final isSelected = index == i;
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        return onChangeRoute?.call(
                          items[i]['route']?.toString() ?? '',
                        );
                      },
                      child: Container(
                        color: Colors.transparent,
                        constraints: BoxConstraints(minWidth: 70),
                        child: Column(
                          mainAxisAlignment: .end,
                          children: [
                            if (items[i]['icon'] is IconData) ...[
                              IconWidget(
                                items[i]['icon'],
                                color: isSelected
                                    ? context.color.primary
                                    : context.color.onSurface.withValues(
                                        alpha: .7,
                                      ),
                              ),
                              SizedBox(height: context.height * .01),
                            ],
                            TextWidget(
                              items[i]['label']?.toString() ?? '',
                              fontWeight: isSelected ? .w600 : .w500,
                              style: context.font.bodySmall,
                              color: isSelected
                                  ? context.color.primary
                                  : context.color.onSurface.withValues(
                                      alpha: .7,
                                    ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
