import 'package:poke/src/ui/widgets/icon_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class IconButtonWidget extends StatelessWidget {
  const IconButtonWidget({
    super.key,
    required this.icon,
    this.width = 50,
    this.height = 50,
    this.size = 24,
    this.color,
    this.background,
    this.border,
    this.onTap,
  });
  final IconData icon;
  final double width, height, size;
  final Color? color, background;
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
        decoration: BoxDecoration(
          shape: .circle,
          border: border,
          color: background,
        ),
        child: IconWidget(icon, color: color, size: size),
      ),
    );
  }
}
