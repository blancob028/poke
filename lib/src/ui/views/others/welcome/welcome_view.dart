import 'package:poke/src/ui/views/others/welcome/welcome_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/text_button_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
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
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final item = viewModel.onboarding[index];
                  return _OnboardingPageItem(
                    image: item['image']?.toString() ?? '',
                    title: switch (index) {
                      0 => context.l10n.onboarding_step1_title,
                      1 => context.l10n.onboarding_step2_title,
                      _ => '',
                    },
                    description: switch (index) {
                      0 => context.l10n.onboarding_step1_description,
                      1 => context.l10n.onboarding_step2_description,
                      _ => '',
                    },
                  );
                },
              ),
            ),
            SizedBox(height: context.height * 0.01),
            _WelcomeFooter(viewModel: viewModel),
            SizedBox(height: context.height * 0.01),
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
          Container(
            alignment: .center,
            constraints: BoxConstraints(minHeight: context.height * 0.35),
            child: image.trim().isNotEmpty
                ? Image.asset(image, fit: .contain)
                : Container(),
          ),
          SizedBox(height: context.height * 0.03),
          TextWidget(
            title,
            textAlign: .center,
            fontWeight: .w500,
            color: context.color.onSurface,
            style: context.font.headlineSmall,
          ),
          SizedBox(height: context.height * 0.02),
          TextWidget(
            description,
            textAlign: .center,
            style: context.font.bodyMedium,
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
      padding: .symmetric(horizontal: context.width * 0.06),
      child: Obx(() {
        final indexPage = viewModel.indexPage;
        return Column(
          children: [
            Row(
              mainAxisAlignment: .center,
              children: [
                ...List.generate(
                  viewModel.onboarding.length,
                  (index) => Container(
                    width: indexPage == index ? _dotSize * 3 : _dotSize,
                    height: indexPage == index ? _dotSize : _dotSize,
                    margin: const .symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      borderRadius: .circular(24),
                      color: indexPage == index
                          ? context.color.primary
                          : context.color.primary.withValues(alpha: 0.25),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: context.height * 0.02),
            TextButtonWidget(
              alignment: .center,
              text: viewModel.indexPage >= viewModel.onboarding.length - 1
                  ? context.l10n.lets_start
                  : context.l10n.text_continue,
              onTap: viewModel.onTapNext,
            ),
          ],
        );
      }),
    );
  }
}
