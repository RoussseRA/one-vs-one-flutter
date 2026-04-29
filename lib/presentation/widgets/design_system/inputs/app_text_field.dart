import 'package:flutter/material.dart';
import '../enums/text_field_border.dart';

/// Themed text field that wraps [TextFormField] and replaces it throughout
/// the app.  Works inside a [Form] and supports all standard states.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.obscureText = false,
    this.maxLines = 1,
    this.errorText,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.fillColor,
    this.border = TextFieldBorder.outline,
    this.borderColor,
    this.borderRadius,
    this.contentPadding,
    this.focusNode,
    this.autofocus = false,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final FormFieldValidator<String>? validator;
  final bool obscureText;
  final int maxLines;
  final String? errorText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final Color? fillColor;
  final TextFieldBorder border;
  final Color? borderColor;
  final BorderRadius? borderRadius;
  final EdgeInsets? contentPadding;
  final FocusNode? focusNode;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final cs     = Theme.of(context).colorScheme;
    final radius = borderRadius ?? BorderRadius.circular(12);
    final bc     = borderColor ?? cs.outline;
    final fill   = fillColor ?? cs.surfaceContainerHighest;

    InputBorder _border(Color color) {
      return border == TextFieldBorder.outline
          ? OutlineInputBorder(borderRadius: radius, borderSide: BorderSide(color: color))
          : UnderlineInputBorder(borderSide: BorderSide(color: color));
    }

    return TextFormField(
      controller:      controller,
      focusNode:       focusNode,
      autofocus:       autofocus,
      obscureText:     obscureText,
      maxLines:        obscureText ? 1 : maxLines,
      keyboardType:    keyboardType,
      textInputAction: textInputAction,
      onChanged:       onChanged,
      onFieldSubmitted: onSubmitted,
      enabled:         enabled,
      validator:       validator,
      decoration: InputDecoration(
        labelText:      label,
        hintText:       hint,
        errorText:      errorText,
        prefixIcon:     prefixIcon,
        suffixIcon:     suffixIcon,
        filled:         true,
        fillColor:      enabled ? fill : fill.withOpacity(0.5),
        contentPadding: contentPadding ?? const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border:              _border(bc),
        enabledBorder:       _border(bc),
        focusedBorder:       _border(cs.primary).copyWith(borderSide: BorderSide(color: cs.primary, width: 2)),
        errorBorder:         _border(cs.error),
        focusedErrorBorder:  _border(cs.error).copyWith(borderSide: BorderSide(color: cs.error, width: 2)),
        disabledBorder:      _border(bc.withOpacity(0.4)),
      ),
    );
  }
}

extension on InputBorder {
  InputBorder copyWith({BorderSide? borderSide}) {
    if (this is OutlineInputBorder) {
      final o = this as OutlineInputBorder;
      return OutlineInputBorder(borderRadius: o.borderRadius, borderSide: borderSide ?? o.borderSide);
    }
    if (this is UnderlineInputBorder) {
      return UnderlineInputBorder(borderSide: borderSide ?? (this as UnderlineInputBorder).borderSide);
    }
    return this;
  }
}
