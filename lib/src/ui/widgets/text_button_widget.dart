import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/ui/widgets/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/utils.dart';

class TextButtonWidget extends StatelessWidget {
  const TextButtonWidget({
    super.key,
    required this.text,
    this.width,
    this.height,
    this.radius,
    this.color,
    this.border,
    this.background,
    this.alignment,
    this.style,
    this.constraints,
    this.padding,
    this.onTap,
  });

  final String text;
  final double? width, height;
  final BorderRadiusGeometry? radius;
  final Color? color, border, background;
  final AlignmentGeometry? alignment;
  final TextStyle? style;
  final BoxConstraints? constraints;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        return onTap?.call();
      },
      child: Container(
        width: width,
        height: height,
        padding: padding ?? .symmetric(horizontal: context.width * .04),
        alignment: alignment,
        constraints: constraints ?? BoxConstraints(minHeight: 58),
        decoration: BoxDecoration(
          borderRadius: radius ?? .circular(100),
          color: onTap != null
              ? background ?? context.color.primary
              : context.color.primary.withValues(alpha: 0.1),
          border: border != null && onTap != null ? .all(color: border!) : null,
        ),
        child: TextWidget(
          text,
          color: onTap != null
              ? color ?? context.color.onPrimary
              : context.color.onSurface.withValues(alpha: .25),
          maxLines: 2,
          style: style,
          lineHeight: 1.2,
          fontWeight: .w500,
          textAlign: .center,
          overflow: .ellipsis,
        ),
      ),
    );
  }
}
