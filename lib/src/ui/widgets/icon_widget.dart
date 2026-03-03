import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class IconWidget extends StatelessWidget {
  const IconWidget(this.icon, {super.key, this.color, this.size = 24});

  final IconData icon;
  final Color? color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: size,
      color: color ?? context.color.onSurface,
    );
  }
}
