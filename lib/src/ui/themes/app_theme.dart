import 'package:poke/src/core/constants/colors_enum.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData appTheme(Brightness brightness, BuildContext context) {
    return ThemeData(
      fontFamily: "AppFont",
      useMaterial3: true,
      splashColor: Colors.transparent,
      colorScheme: ColorScheme.fromSeed(
        brightness: brightness,
        seedColor: AppColors.primary,
        dynamicSchemeVariant: .rainbow,
      ),
      carouselViewTheme: CarouselViewThemeData(
        shape: RoundedSuperellipseBorder(borderRadius: .circular(28.0)),
      ),
    );
  }
}
