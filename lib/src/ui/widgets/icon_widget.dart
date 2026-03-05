import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class IconWidget extends StatelessWidget {
  const IconWidget(
    this.icon, {
    super.key,
    this.color,
    this.size = 24,
    this.gradient,
  });

  final IconData icon;
  final Color? color;
  final double size;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? context.color.onSurface;

    if (gradient != null) {
      return ShaderMask(
        shaderCallback: (bounds) => gradient!.createShader(bounds),
        blendMode: BlendMode.srcIn,
        child: Icon(
          icon,
          size: size,
          color: Colors.white,
        ),
      );
    }

    return Icon(
      icon,
      size: size,
      color: effectiveColor,
    );
  }
}
