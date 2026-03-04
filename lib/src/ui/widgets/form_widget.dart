import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FormWidget extends StatelessWidget {
  const FormWidget({
    super.key,
    this.controller,
    this.focusNode,
    this.label,
    this.hint,
    this.textAlign = .start,
    this.keyboardType = .text,
    this.inputAction = .done,
    this.inputFormatters,
    this.prefixIcon,
    this.contentPadding,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label, hint;
  final TextAlign textAlign;
  final TextInputType keyboardType;
  final TextInputAction inputAction;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? prefixIcon;
  final EdgeInsets? contentPadding;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged, onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    InputBorder outline = OutlineInputBorder(
      gapPadding: 2.0,
      borderRadius: .circular(100),
      borderSide: BorderSide(
        width: 1,
        color: context.color.onSurface.withValues(alpha: 0.5),
      ),
    );

    return Form(
      autovalidateMode: .onUserInteraction,
      child: TextFormField(
        focusNode: focusNode,
        controller: controller,
        keyboardType: keyboardType,
        style: context.font.bodyLarge,
        textAlign: textAlign,
        textInputAction: inputAction,
        inputFormatters: inputFormatters,
        textAlignVertical: TextAlignVertical.center,
        onChanged: onChanged,
        validator: validator,
        onFieldSubmitted: onFieldSubmitted,
        decoration: InputDecoration(
          hintText: hint,
          labelText: label,
          prefixIcon: prefixIcon,
          contentPadding: contentPadding,
          labelStyle: context.font.bodyLarge,
          hintStyle: context.font.bodyLarge?.copyWith(
            color: context.color.onSurface.withValues(alpha: 0.5),
          ),
          errorStyle: context.font.bodySmall?.copyWith(
            color: context.color.error,
          ),
          border: outline,
          enabledBorder: outline,
          focusedBorder: outline.copyWith(
            borderSide: outline.borderSide.copyWith(
              width: 1.5,
              color: context.color.onSurface,
            ),
          ),
          disabledBorder: outline.copyWith(
            borderSide: outline.borderSide.copyWith(
              color: context.color.onSurface.withValues(alpha: 0.25),
            ),
          ),
          errorBorder: outline.copyWith(
            borderSide: outline.borderSide.copyWith(color: context.color.error),
          ),
          focusedErrorBorder: outline.copyWith(
            borderSide: outline.borderSide.copyWith(
              color: context.color.error,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}
