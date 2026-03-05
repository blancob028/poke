import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

class AppbarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppbarWidget({
    super.key,
    this.title,
    this.actions = const [],
    this.onTapBack,
  });
  final String? title;
  final List<Widget> actions;
  final VoidCallback? onTapBack;
  
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight * 1.2);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.color.surface,
      child: SafeArea(
        child: Container(
          height: preferredSize.height,
          padding: .symmetric(horizontal: context.width * 0.06),
          child: Row(
            children: [
              Expanded(
                child: TextWidget(
                  title ?? "",
                  maxLines: 2,
                  lineHeight: 1.2,
                  textAlign: .start,
                  overflow: .ellipsis,
                  fontWeight: .w600,
                  color: context.color.onSurface,
                  style: context.font.headlineLarge,
                ),
              ),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }
}
