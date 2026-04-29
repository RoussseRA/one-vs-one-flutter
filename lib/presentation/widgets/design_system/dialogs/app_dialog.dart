import 'package:flutter/material.dart';

/// Generic dialog wrapper.  Pass any [child] as the dialog body.
class AppDialog extends StatelessWidget {
  const AppDialog({
    super.key,
    required this.child,
    this.dismissible = true,
    this.backgroundColor,
    this.borderRadius,
    this.elevation,
    this.constraints,
  });

  final Widget child;
  final bool dismissible;
  final Color? backgroundColor;
  final BorderRadius? borderRadius;
  final double? elevation;
  final BoxConstraints? constraints;

  /// Helper to show this dialog.
  static Future<T?> show<T>(
    BuildContext context, {
    required Widget child,
    bool dismissible = true,
    Color? backgroundColor,
    BorderRadius? borderRadius,
    double? elevation,
    BoxConstraints? constraints,
  }) =>
      showDialog<T>(
        context: context,
        barrierDismissible: dismissible,
        builder: (_) => AppDialog(
          dismissible: dismissible,
          backgroundColor: backgroundColor,
          borderRadius: borderRadius,
          elevation: elevation,
          constraints: constraints,
          child: child,
        ),
      );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Dialog(
      backgroundColor: backgroundColor ?? cs.surface,
      elevation: elevation ?? 8,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius ?? BorderRadius.circular(20),
      ),
      child: ConstrainedBox(
        constraints: constraints ?? const BoxConstraints(maxWidth: 400),
        child: child,
      ),
    );
  }
}
