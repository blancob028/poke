import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';

class TextWidget extends StatelessWidget {
  const TextWidget(
    this.data, {
    super.key,
    this.color,
    this.background,
    this.maxLines,
    this.softWrap,
    this.style,
    this.textScale = 1.0,
    this.lineHeight,
    this.textAlign = TextAlign.start,
    this.shadows,
    this.overflow,
    this.fontWeight,
    this.decoration,
  });

  final String data;
  final Color? color, background;
  final int? maxLines;
  final bool? softWrap;
  final TextStyle? style;
  final double textScale;
  final double? lineHeight;
  final TextAlign textAlign;
  final List<Shadow>? shadows;
  final TextOverflow? overflow;
  final FontWeight? fontWeight;
  final TextDecoration? decoration;

  @override
  Widget build(BuildContext context) {
    final myStyle = style ?? context.font.bodyLarge;

    return Text(
      data,
      maxLines: maxLines,
      softWrap: softWrap,
      overflow: overflow,
      textAlign: textAlign,
      textScaler: TextScaler.linear(textScale),
      style: myStyle?.copyWith(
        color: color ?? context.color.onSurface,
        height: lineHeight,
        fontWeight: fontWeight ?? FontWeight.normal,
        decoration: decoration,
        shadows: shadows,
        backgroundColor: background,
        decorationColor: color ?? context.color.onSurface,
      ),
    );
  }
}
