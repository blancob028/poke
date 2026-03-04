import 'package:poke/src/ui/views/main/views/profile/profile_view_model.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/appbar_widget.dart';
import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, required this.viewModel});
  final ProfileViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppbarWidget(title: context.l10n.profile));
  }
}
