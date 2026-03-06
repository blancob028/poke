import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/utils.dart';

class TypeChipWidget extends StatelessWidget {
  const TypeChipWidget({super.key, required this.data});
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
