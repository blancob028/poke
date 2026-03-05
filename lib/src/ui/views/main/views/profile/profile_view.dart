import 'package:poke/src/ui/views/main/views/profile/profile_view_model.dart';
import 'package:get/get_utils/src/extensions/context_extensions.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/core/constants/app_assets.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, required this.viewModel});
  final ProfileViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarWidget(title: context.l10n.profile),
      body: SafeArea(
        child: Container(
          alignment: .center,
          width: context.width,
          height: context.height,
          child: SingleChildScrollView(
            padding: .symmetric(horizontal: context.width * 0.06),
            child: Column(
              children: [
                Container(
                  alignment: .center,
                  constraints: BoxConstraints(minHeight: context.height * 0.3),
                  child: Image.asset(AppAssets.verySoon, fit: .contain),
                ),
                SizedBox(height: context.height * 0.03),
                TextWidget(
                  context.l10n.coming_soon_title,
                  textAlign: .center,
                  fontWeight: .w500,
                  color: context.color.onSurface,
                  style: context.font.titleLarge,
                ),
                SizedBox(height: context.height * 0.02),
                TextWidget(
                  context.l10n.coming_soon_description,
                  textAlign: .center,
                  style: context.font.bodyMedium,
                  color: context.color.onSurface,
                ),
                SizedBox(height: context.height * 0.03),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
