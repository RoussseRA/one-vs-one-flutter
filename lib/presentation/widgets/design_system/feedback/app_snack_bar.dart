import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../enums/snack_bar_position.dart';
import '../enums/snack_bar_type.dart';

/// Static helper that shows themed SnackBars.
abstract final class AppSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    SnackBarType type = SnackBarType.info,
    Duration? duration,
    ({String label, VoidCallback onPressed})? action,
    SnackBarPosition position = SnackBarPosition.bottom,
    IconData? icon,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();

    final (Color bg, Color fg, IconData defaultIcon) = switch (type) {
      SnackBarType.success => (AppColors.success,              Colors.white, Icons.check_circle_outline),
      SnackBarType.error   => (AppColors.error,                Colors.white, Icons.error_outline),
      SnackBarType.warning => (AppColors.warning,              Colors.black87, Icons.warning_amber_rounded),
      SnackBarType.info    => (AppColors.info,                 Colors.white, Icons.info_outline),
    };

    messenger.showSnackBar(
      SnackBar(
        duration: duration ?? const Duration(seconds: 3),
        behavior: SnackBarBehavior.floating,
        backgroundColor: bg,
        margin: position == SnackBarPosition.top
            ? EdgeInsets.only(
                bottom: MediaQuery.of(context).size.height - 120,
                left: 16, right: 16)
            : const EdgeInsets.fromLTRB(16, 0, 16, 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Row(
          children: [
            Icon(icon ?? defaultIcon, color: fg, size: 20),
            const SizedBox(width: 12),
            Expanded(child: Text(message, style: TextStyle(color: fg, fontSize: 14, fontWeight: FontWeight.w500))),
          ],
        ),
        action: action != null
            ? SnackBarAction(
                label: action.label,
                textColor: fg,
                onPressed: action.onPressed,
              )
            : null,
      ),
    );
  }
}
