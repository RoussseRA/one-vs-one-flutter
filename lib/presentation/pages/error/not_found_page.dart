import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Icon(Icons.search_off, size: 80, color: AppColors.neutral300),
            const SizedBox(height: 24),
            const TextHeadlineMedium('404'),
            const SizedBox(height: 8),
            TextHeadlineSmall('Página no encontrada', textAlign: TextAlign.center),
            const SizedBox(height: 8),
            TextBodyMedium('La página que buscas no existe o fue movida.', textAlign: TextAlign.center, color: AppColors.lightFgMuted),
            const SizedBox(height: 32),
            AppButton(text: 'Ir al inicio', onPressed: () => context.go(Routes.home)),
          ]),
        ),
      ),
    );
  }
}
