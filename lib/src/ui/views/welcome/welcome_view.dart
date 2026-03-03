import 'package:poke/src/ui/views/welcome/welcome_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/text_button_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key, required this.viewModel});
  final WelcomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: viewModel.pageController,
                onPageChanged: viewModel.onPageChanged,
                itemCount: viewModel.onboarding.length,
                itemBuilder: (context, index) {
                  final item = viewModel.onboarding[index];
                  return _OnboardingPageItem(
                    image: item['image'],
                    title: switch (index) {
                      0 => context.l10n.onboarding_step1_title,
                      1 => context.l10n.onboarding_step2_title,
                      2 => context.l10n.onboarding_step3_title,
                      _ => '',
                    },
                    description: switch (index) {
                      0 => context.l10n.onboarding_step1_description,
                      1 => context.l10n.onboarding_step2_description,
                      2 => context.l10n.onboarding_step3_description,
                      _ => '',
                    },
                  );
                },
              ),
            ),
            SizedBox(height: context.height * 0.04),
            _WelcomeFooter(viewModel: viewModel),
          ],
        ),
      ),
    );
  }
}

/// Un paso del onboarding: imagen central grande, título y descripción (opacidad 0.7).
class _OnboardingPageItem extends StatelessWidget {
  const _OnboardingPageItem({
    required this.image,
    required this.title,
    required this.description,
  });
  final String image, title, description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .symmetric(horizontal: context.width * 0.06),
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Expanded(
            flex: 3,
            child: Center(
              child: image.trim().isNotEmpty
                  ? SvgPicture.asset(image, fit: .contain)
                  : const SizedBox.shrink(),
            ),
          ),
          SizedBox(height: context.height * 0.04),
          Text(
            title,
            style: context.font.headlineSmall?.copyWith(
              color: context.color.onSurface,
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: context.height * 0.02),
          TextWidget(
            description,
            textAlign: .center,
            color: context.color.onSurface,
          ),
        ],
      ),
    );
  }
}

/// Footer: lista genérica de dots (3 items, tamaño 10) y botón filled Continuar/Finalizar.
class _WelcomeFooter extends StatelessWidget {
  const _WelcomeFooter({required this.viewModel});
  final WelcomeViewModel viewModel;
  static const double _dotSize = 10;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              viewModel.onboarding.length,
              (index) => Obx(() {
                final isSelected = viewModel.indexPage == index;
                return Container(
                  width: _dotSize,
                  height: _dotSize,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? context.color.primary
                        : context.color.onSurface.withOpacity(0.3),
                  ),
                );
              }),
            ),
          ),
          SizedBox(height: context.height * 0.02),
          Obx(() {
            return TextButtonWidget(
              text: viewModel.indexPage >= viewModel.onboarding.length - 1
                  ? context.l10n.text_finish
                  : context.l10n.text_continue,
              onTap: viewModel.onTapNext,
            );
          }),
        ],
      ),
    );
  }
}
