import 'package:poke/src/core/l10n/gen/app_localizations.dart';
import 'package:flutter/material.dart';

extension ContextExtension on BuildContext {
  /// Verifica si el dispositivo es mobile (ancho < 600px)
  /// ```dart
  /// context.isMobile; // returns true/false
  /// ```
  bool get isMobile => MediaQuery.of(this).size.width < 600;

  /// Verifica si el dispositivo es una tablet
  /// ```dart
  /// context.isTablet; // returns true/false
  /// ```
  bool get isTablet =>
      MediaQuery.of(this).size.width > 600 &&
      MediaQuery.of(this).size.width < 1024;

  /// Validates if the device is a tablet and in landscape orientation
  /// ```dart
  /// context.isTabletLandscape; // returns true/false
  /// ```
  bool get isTabletLandscape =>
      MediaQuery.of(this).size.width > 600 &&
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Verifica si el dispositivo está en orientación horizontal (landscape)
  /// ```dart
  /// context.isLandscape; // returns true/false
  /// ```
  bool get isLandscape =>
      MediaQuery.of(this).orientation == Orientation.landscape;

  /// Verifica si el dispositivo está en orientación vertical (portrait)
  /// ```dart
  /// context.isPortrait; // returns true/false
  /// ```
  bool get isPortrait =>
      MediaQuery.of(this).orientation == Orientation.portrait;

  /// Acceso al **width** del Mediaquery
  double get width => MediaQuery.of(this).size.width;

  /// Acceso al **height** del Mediaquery
  double get height => MediaQuery.of(this).size.height;

  /// Localizaciones de la app
  /// ```dart
  /// context.l10n.appTitle;
  /// ```
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Tipografia de la app, ejemplo de uso:
  /// ```dart
  /// context.bodyLarge
  /// ```
  TextTheme get font => Theme.of(this).textTheme;

  /// ColorScheme de la app
  /// ```dart
  /// context.colorScheme;
  /// ```
  ColorScheme get color => Theme.of(this).colorScheme;
}
