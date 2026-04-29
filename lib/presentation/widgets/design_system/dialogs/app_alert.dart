import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../buttons/app_button.dart';
import '../enums/alert_type.dart';
import '../enums/button_type.dart';
import '../typography/app_text_widgets.dart';
import 'app_dialog.dart';

/// Pre-built alert dialogs.  Uses [AppDialog] and [AppButton] internally.
abstract final class AppAlert {
  static Future<void> success(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onConfirm,
    String? confirmText,
    bool dismissible = true,
  }) =>
      _show(context, type: AlertType.success, title: title, message: message, onConfirm: onConfirm, confirmText: confirmText, dismissible: dismissible);

  static Future<void> error(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onConfirm,
    String? confirmText,
    bool dismissible = true,
  }) =>
      _show(context, type: AlertType.error, title: title, message: message, onConfirm: onConfirm, confirmText: confirmText, dismissible: dismissible);

  static Future<void> warning(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    String? confirmText,
    String? cancelText,
    bool dismissible = true,
  }) =>
      _show(context, type: AlertType.warning, title: title, message: message, onConfirm: onConfirm, onCancel: onCancel, confirmText: confirmText, cancelText: cancelText, dismissible: dismissible);

  static Future<void> confirm(
    BuildContext context, {
    required String title,
    required String message,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    String? confirmText,
    String? cancelText,
    bool dismissible = true,
  }) =>
      _show(context, type: AlertType.confirm, title: title, message: message, onConfirm: onConfirm, onCancel: onCancel, confirmText: confirmText, cancelText: cancelText, dismissible: dismissible);

  // ── Internal ────────────────────────────────────────────────────────
  static Future<void> _show(
    BuildContext context, {
    required AlertType type,
    required String title,
    required String message,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
    String? confirmText,
    String? cancelText,
    bool dismissible = true,
  }) =>
      AppDialog.show(
        context,
        dismissible: dismissible,
        child: _AlertBody(
          type: type,
          title: title,
          message: message,
          onConfirm: onConfirm,
          onCancel: onCancel,
          confirmText: confirmText,
          cancelText: cancelText,
        ),
      );
}

class _AlertBody extends StatelessWidget {
  const _AlertBody({
    required this.type,
    required this.title,
    required this.message,
    this.onConfirm,
    this.onCancel,
    this.confirmText,
    this.cancelText,
  });

  final AlertType type;
  final String title;
  final String message;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final String? confirmText;
  final String? cancelText;

  IconData get _icon => switch (type) {
        AlertType.success => Icons.check_circle_outline,
        AlertType.error   => Icons.error_outline,
        AlertType.warning => Icons.warning_amber_rounded,
        AlertType.confirm => Icons.help_outline,
      };

  Color get _color => switch (type) {
        AlertType.success => AppColors.success,
        AlertType.error   => AppColors.error,
        AlertType.warning => AppColors.warning,
        AlertType.confirm => AppColors.info,
      };

  bool get _hasCancelButton =>
      type == AlertType.warning || type == AlertType.confirm;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(_icon, color: _color, size: 52),
          const SizedBox(height: 16),
          TextTitleLarge(title, textAlign: TextAlign.center),
          const SizedBox(height: 8),
          TextBodyMedium(message, textAlign: TextAlign.center, color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)),
          const SizedBox(height: 24),
          if (_hasCancelButton)
            Row(children: [
              Expanded(
                child: AppButton(
                  text: cancelText ?? 'Cancelar',
                  type: ButtonType.outlined,
                  onPressed: () { Navigator.of(context).pop(); onCancel?.call(); },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  text: confirmText ?? 'Aceptar',
                  onPressed: () { Navigator.of(context).pop(); onConfirm?.call(); },
                ),
              ),
            ])
          else
            AppButton(
              text: confirmText ?? 'Aceptar',
              onPressed: () { Navigator.of(context).pop(); onConfirm?.call(); },
            ),
        ],
      ),
    );
  }
}
