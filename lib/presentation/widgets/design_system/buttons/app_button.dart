import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../enums/button_size.dart';
import '../enums/button_type.dart';

/// Highly customisable button that replaces [ElevatedButton] / [OutlinedButton]
/// / [TextButton] throughout the app.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.text,
    this.onPressed,
    this.type = ButtonType.primary,
    this.size = ButtonSize.medium,
    this.textColor,
    this.backgroundColor,
    this.icon,
    this.fullWidth = true,
    this.enabled = true,
    this.isLoading = false,
    this.borderRadius,
  });

  final String text;
  final VoidCallback? onPressed;
  final ButtonType type;
  final ButtonSize size;
  final Color? textColor;
  final Color? backgroundColor;
  final IconData? icon;
  final bool fullWidth;
  final bool enabled;
  final bool isLoading;
  final BorderRadius? borderRadius;

  // ── Size tokens ────────────────────────────────────────────────────
  static const _paddings = {
    ButtonSize.small:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    ButtonSize.medium: EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ButtonSize.large:  EdgeInsets.symmetric(horizontal: 28, vertical: 18),
  };
  static const _fontSizes = {
    ButtonSize.small: 12.0, ButtonSize.medium: 14.0, ButtonSize.large: 16.0,
  };
  static const _minHeights = {
    ButtonSize.small: 36.0, ButtonSize.medium: 48.0, ButtonSize.large: 56.0,
  };
  static const _loaderSizes = {
    ButtonSize.small: 14.0, ButtonSize.medium: 18.0, ButtonSize.large: 22.0,
  };

  @override
  Widget build(BuildContext context) {
    final theme   = Theme.of(context);
    final cs      = theme.colorScheme;
    final bool active = enabled && !isLoading;

    // ── Resolve colors ─────────────────────────────────────────────
    Color bgColor, fgColor;
    Border? border;

    switch (type) {
      case ButtonType.primary:
        bgColor = backgroundColor ?? cs.primary;
        fgColor = textColor ?? cs.onPrimary;
      case ButtonType.secondary:
        bgColor = backgroundColor ?? cs.secondary;
        fgColor = textColor ?? cs.onSecondary;
      case ButtonType.outlined:
        bgColor = Colors.transparent;
        fgColor = textColor ?? cs.primary;
        border  = Border.all(color: cs.primary, width: 1.5);
      case ButtonType.text:
        bgColor = Colors.transparent;
        fgColor = textColor ?? cs.primary;
    }

    if (!active) {
      bgColor = bgColor.withOpacity(0.5);
      fgColor = fgColor.withOpacity(0.5);
    }

    final padding    = _paddings[size]!;
    final fontSize   = _fontSizes[size]!;
    final minHeight  = _minHeights[size]!;
    final loaderSize = _loaderSizes[size]!;
    final radius     = borderRadius ?? BorderRadius.circular(12);

    Widget child;
    if (isLoading) {
      child = SizedBox(
        width: loaderSize, height: loaderSize,
        child: CircularProgressIndicator(strokeWidth: 2, color: fgColor),
      );
    } else {
      child = Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: fgColor, size: fontSize + 2),
            const SizedBox(width: 8),
          ],
          Text(
            text,
            style: TextStyle(
              color: fgColor,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
        ],
      );
    }

    final button = Material(
      color: bgColor,
      borderRadius: radius,
      child: InkWell(
        onTap: active ? onPressed : null,
        borderRadius: radius,
        child: Container(
          constraints: BoxConstraints(minHeight: minHeight),
          padding: padding,
          decoration: BoxDecoration(
            borderRadius: radius,
            border: border,
            boxShadow: type == ButtonType.primary && active
                ? [BoxShadow(color: AppColors.brandNavy.withOpacity(0.2), blurRadius: 12, offset: const Offset(0, 4))]
                : null,
          ),
          alignment: Alignment.center,
          child: child,
        ),
      ),
    );

    return fullWidth ? SizedBox(width: double.infinity, child: button) : button;
  }
}
