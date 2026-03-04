import 'package:poke/src/ui/views/main/views/home/home_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/icon_button_widget.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:poke/src/ui/widgets/form_widget.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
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
              onChanged: (value) {},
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
