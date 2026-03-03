import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/core/constants/colors_enum.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData appTheme(Brightness brightness, BuildContext context) {
    return ThemeData(
      fontFamily: "AppFont",
      useMaterial3: true,
      brightness: brightness,
      splashColor: Colors.transparent,
      colorSchemeSeed: AppColors.primary,
      scaffoldBackgroundColor: context.color.surface,
      carouselViewTheme: CarouselViewThemeData(
        shape: RoundedSuperellipseBorder(borderRadius: .circular(28.0)),
      ),
    );
  }
}
