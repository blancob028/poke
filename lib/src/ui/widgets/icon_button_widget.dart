import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:poke/src/ui/widgets/icon_widget.dart';

class IconButtonWidget extends StatelessWidget {
  const IconButtonWidget({
    super.key,
    required this.icon,
    this.width = 50,
    this.height = 50,
    this.size = 24,
    this.radius = 8,
    this.isCircular = false,
    this.shadow = const [],
    this.color,
    this.background,
    this.padding,
    this.border,
    this.onTap,
  });  final IconData icon;
  final double width, height, size, radius;
  final bool isCircular;
  final List<BoxShadow> shadow;
  final Color? color, background;
  final EdgeInsetsGeometry? padding;
  final BoxBorder? border;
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
        padding: padding,
        decoration: BoxDecoration(
          color: background,
          boxShadow: shadow,
          borderRadius: isCircular ? null : BorderRadius.circular(radius),
          shape: isCircular ? BoxShape.circle : BoxShape.rectangle,
          border: border,
        ),
        child: IconWidget(icon, color: color, size: size),
      ),
    );
  }
}
