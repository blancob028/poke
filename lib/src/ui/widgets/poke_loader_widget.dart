import 'dart:math' as math;

import 'package:poke/src/core/constants/app_assets.dart';
import 'package:flutter/material.dart';

/// Loader que muestra el logo de la app con una animación de giro circular repetida.
class PokeLoaderWidget extends StatefulWidget {
  const PokeLoaderWidget({super.key, this.size = 100});
  final double size;

  @override
  State<PokeLoaderWidget> createState() => _PokeLoaderWidgetState();
}

class _PokeLoaderWidgetState extends State<PokeLoaderWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();

    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        // _animation.value va de 0 a 1 en cada ciclo; 2π radianes = una vuelta completa (360°).
        // Así el logo gira una vuelta entera por cada repetición del controller.
        return Transform.rotate(
          angle: _animation.value * 2 * math.pi,
          child: child,
        );
      },
      child: Image.asset(
        AppAssets.logo,
        width: widget.size,
        height: widget.size,
      ),
    );
  }
}
