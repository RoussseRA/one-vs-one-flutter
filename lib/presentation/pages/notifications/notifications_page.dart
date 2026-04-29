import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/enums/notification_type.dart';
import '../../cubits/notifications/notifications_cubit.dart';
import '../../cubits/notifications/notifications_state.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});
  @override State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override void initState() { super.initState(); context.read<NotificationsCubit>().loadNotifications(); }

  IconData _iconFor(NotificationType t) => switch (t) {
    NotificationType.like    => Icons.favorite,
    NotificationType.comment => Icons.chat_bubble,
    NotificationType.follow  => Icons.person_add,
    NotificationType.message => Icons.mail,
    NotificationType.mention => Icons.alternate_email,
    NotificationType.system  => Icons.info,
  };

  Color _colorFor(NotificationType t) => switch (t) {
    NotificationType.like    => AppColors.brandRed,
    NotificationType.comment => AppColors.brandNavy,
    NotificationType.follow  => AppColors.brandOrange,
    NotificationType.message => AppColors.info,
    NotificationType.mention => AppColors.brandNavy,
    NotificationType.system  => AppColors.neutral500,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextTitleMedium('Notificaciones'),
        actions: [TextButton(onPressed: () => context.read<NotificationsCubit>().markAllAsRead(), child: const TextLabelMedium('Marcar todo'))],
      ),
      body: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (_, state) {
          if (state.isLoading) return const Center(child: CircularProgressIndicator());
          final notifs = state.data ?? [];
          if (notifs.isEmpty) return const Center(child: TextBodyMedium('Sin notificaciones'));
          return ListView.separated(
            itemCount: notifs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final n = notifs[i];
              return ListTile(
                tileColor: n.isRead ? null : AppColors.primaryTint,
                leading: CircleAvatar(backgroundColor: _colorFor(n.type), child: Icon(_iconFor(n.type), color: Colors.white, size: 18)),
                title: TextBodyMedium(n.message),
                subtitle: TextBodySmall(n.actorName),
                trailing: n.isRead ? null : Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.brandOrange, shape: BoxShape.circle)),
                onTap: () => context.read<NotificationsCubit>().markAsRead(n.id),
              );
            },
          );
        },
      ),
    );
  }
}
