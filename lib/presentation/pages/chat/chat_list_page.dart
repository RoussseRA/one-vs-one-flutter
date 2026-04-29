import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/chat/chat_cubit.dart';
import '../../cubits/chat/chat_state.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class ChatListPage extends StatefulWidget {
  const ChatListPage({super.key});
  @override State<ChatListPage> createState() => _ChatListPageState();
}

class _ChatListPageState extends State<ChatListPage> {
  @override void initState() { super.initState(); context.read<ChatListCubit>().loadConversations(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextTitleMedium('Mensajes')),
      body: BlocBuilder<ChatListCubit, ChatListState>(
        builder: (_, state) {
          if (state.isLoading) return const Center(child: CircularProgressIndicator());
          final convs = state.data ?? [];
          if (convs.isEmpty) return const Center(child: TextBodyMedium('No hay conversaciones'));
          return ListView.separated(
            itemCount: convs.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final c = convs[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.brandNavy,
                  backgroundImage: c.participantAvatarUrl != null ? NetworkImage(c.participantAvatarUrl!) : null,
                  child: c.participantAvatarUrl == null ? Text(c.participantName[0], style: const TextStyle(color: Colors.white)) : null,
                ),
                title: TextTitleSmall(c.participantName),
                subtitle: TextBodySmall(c.lastMessage?.text ?? '', maxLines: 1),
                trailing: c.unreadCount > 0
                    ? Container(width: 20, height: 20, decoration: const BoxDecoration(color: AppColors.brandOrange, shape: BoxShape.circle),
                        alignment: Alignment.center, child: Text('${c.unreadCount}', style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)))
                    : null,
                onTap: () => context.push(Routes.chatDetailPath(c.id)),
              );
            },
          );
        },
      ),
    );
  }
}
