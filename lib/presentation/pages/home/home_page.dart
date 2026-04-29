import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/notifications/notifications_cubit.dart';
import '../../cubits/notifications/notifications_state.dart';

/// Shell page — bottom nav + router outlet.
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.child});
  final Widget child;

  static const _tabs = [
    (icon: Icons.home_outlined,     active: Icons.home,            path: Routes.feed,          label: 'Feed'),
    (icon: Icons.search_outlined,   active: Icons.search,          path: Routes.search,        label: 'Buscar'),
    (icon: Icons.add_box_outlined,  active: Icons.add_box,         path: Routes.createPost,    label: 'Publicar'),
    (icon: Icons.chat_bubble_outline, active: Icons.chat_bubble,   path: Routes.chatList,      label: 'Mensajes'),
    (icon: Icons.person_outline,    active: Icons.person,          path: Routes.profilePath('me'), label: 'Perfil'),
  ];

  int _indexFor(BuildContext context) {
    final loc = GoRouterState.of(context).matchedLocation;
    for (int i = 0; i < _tabs.length; i++) {
      if (loc.startsWith(_tabs[i].path.replaceAll(':userId', ''))) return i;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final current = _indexFor(context);
    return Scaffold(
      body: child,
      bottomNavigationBar: BlocBuilder<NotificationsCubit, NotificationsState>(
        builder: (_, notifState) => NavigationBar(
          selectedIndex: current,
          onDestinationSelected: (i) => context.go(_tabs[i].path),
          destinations: [
            for (final t in _tabs)
              NavigationDestination(
                icon: Icon(t.icon),
                selectedIcon: Icon(t.active, color: AppColors.brandNavy),
                label: t.label,
              ),
          ],
        ),
      ),
      floatingActionButton: current == 0
          ? FloatingActionButton(
              onPressed: () => context.push(Routes.notifications),
              mini: true,
              backgroundColor: AppColors.brandNavy,
              child: BlocBuilder<NotificationsCubit, NotificationsState>(
                builder: (_, s) => Stack(
                  children: [
                    const Icon(Icons.notifications_outlined, color: Colors.white),
                    if (s.unreadCount > 0)
                      Positioned(
                        right: 0, top: 0,
                        child: Container(
                          width: 10, height: 10,
                          decoration: const BoxDecoration(color: AppColors.brandOrange, shape: BoxShape.circle),
                        ),
                      ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}
