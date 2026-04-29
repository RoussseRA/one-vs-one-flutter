import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/enums/auth_status.dart';
import '../../presentation/cubits/auth/auth_cubit.dart';
import '../../presentation/cubits/auth/auth_state.dart';
import '../../presentation/pages/auth/forgot_password_page.dart';
import '../../presentation/pages/auth/login_page.dart';
import '../../presentation/pages/auth/register_page.dart';
import '../../presentation/pages/chat/chat_detail_page.dart';
import '../../presentation/pages/chat/chat_list_page.dart';
import '../../presentation/pages/error/not_found_page.dart';
import '../../presentation/pages/feed/create_post_page.dart';
import '../../presentation/pages/feed/feed_page.dart';
import '../../presentation/pages/feed/post_detail_page.dart';
import '../../presentation/pages/home/home_page.dart';
import '../../presentation/pages/legal/terms_page.dart';
import '../../presentation/pages/notifications/notifications_page.dart';
import '../../presentation/pages/profile/edit_profile_page.dart';
import '../../presentation/pages/profile/profile_page.dart';
import '../../presentation/pages/search/search_page.dart';
import '../../presentation/pages/splash/splash_page.dart';
import 'routes.dart';

GoRouter createRouter(BuildContext context) {
  return GoRouter(
    initialLocation: Routes.splash,
    debugLogDiagnostics: true,
    errorBuilder: (_, state) => const NotFoundPage(),

    redirect: (ctx, state) {
      final authState = ctx.read<AuthCubit>().state;
      final authStatus = authState.authStatus;

      final isSplash    = state.matchedLocation == Routes.splash;
      final isAuthRoute = [Routes.login, Routes.register, Routes.forgotPassword].contains(state.matchedLocation);
      final isPublic    = [Routes.terms, Routes.notFound].contains(state.matchedLocation);

      if (authStatus == AuthStatus.unknown)  return isSplash ? null : Routes.splash;
      if (authStatus == AuthStatus.unauthenticated && !isAuthRoute && !isSplash && !isPublic) return Routes.login;
      if (authStatus == AuthStatus.authenticated && isAuthRoute) return Routes.home;

      return null;
    },

    refreshListenable: _AuthListenable(context.read<AuthCubit>()),

    routes: [
      GoRoute(path: Routes.splash, builder: (_, __) => const SplashPage()),
      GoRoute(path: Routes.login,  builder: (_, __) => const LoginPage()),
      GoRoute(path: Routes.register, builder: (_, __) => const RegisterPage()),
      GoRoute(path: Routes.forgotPassword, builder: (_, __) => const ForgotPasswordPage()),
      GoRoute(path: Routes.terms, builder: (_, __) => const TermsPage()),
      GoRoute(path: Routes.notFound, builder: (_, __) => const NotFoundPage()),

      ShellRoute(
        builder: (_, __, child) => HomePage(child: child),
        routes: [
          GoRoute(
            path: Routes.home,
            redirect: (_, __) => Routes.feed,
            routes: [
              GoRoute(path: 'feed', builder: (_, __) => const FeedPage()),
              GoRoute(
                path: 'posts/:postId',
                builder: (_, s) => PostDetailPage(postId: s.pathParameters['postId']!),
              ),
              GoRoute(path: 'create-post', builder: (_, __) => const CreatePostPage()),
              GoRoute(
                path: 'profile/:userId',
                builder: (_, s) => ProfilePage(userId: s.pathParameters['userId']!),
              ),
              GoRoute(path: 'edit-profile', builder: (_, __) => const EditProfilePage()),
              GoRoute(path: 'search', builder: (_, __) => const SearchPage()),
              GoRoute(path: 'chat', builder: (_, __) => const ChatListPage()),
              GoRoute(
                path: 'chat/:conversationId',
                builder: (_, s) => ChatDetailPage(conversationId: s.pathParameters['conversationId']!),
              ),
              GoRoute(path: 'notifications', builder: (_, __) => const NotificationsPage()),
            ],
          ),
        ],
      ),
    ],
  );
}

/// Makes GoRouter re-evaluate redirect when [AuthCubit] emits a new state.
class _AuthListenable extends ChangeNotifier {
  late final StreamSubscription<AuthState> _sub;

  _AuthListenable(AuthCubit cubit) {
    _sub = cubit.stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
