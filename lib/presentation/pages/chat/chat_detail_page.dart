import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/chat/chat_cubit.dart';
import '../../cubits/chat/chat_state.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class ChatDetailPage extends StatefulWidget {
  const ChatDetailPage({super.key, required this.conversationId});
  final String conversationId;
  @override State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final _ctrl        = TextEditingController();
  final _scrollCtrl  = ScrollController();

  @override void initState() { super.initState(); context.read<ChatDetailCubit>().loadMessages(widget.conversationId); }
  @override void dispose() { _ctrl.dispose(); _scrollCtrl.dispose(); super.dispose(); }

  void _send() {
    if (_ctrl.text.trim().isEmpty) return;
    context.read<ChatDetailCubit>().sendMessage(_ctrl.text.trim());
    _ctrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextTitleMedium('Conversación')),
      body: Column(children: [
        Expanded(
          child: BlocBuilder<ChatDetailCubit, ChatDetailState>(
            builder: (_, state) {
              if (state.isLoading) return const Center(child: CircularProgressIndicator());
              final msgs = state.data ?? [];
              return ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.all(12),
                itemCount: msgs.length,
                itemBuilder: (_, i) {
                  final m = msgs[i];
                  final myId = context.read<AuthCubit>().state.data?.id;
                  final isMine = myId != null && m.senderId == myId;
                  return Align(
                    alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
                      decoration: BoxDecoration(
                        color: isMine ? AppColors.brandNavy : AppColors.neutral200,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: TextBodyMedium(m.text, color: isMine ? Colors.white : null),
                    ),
                  );
                },
              );
            },
          ),
        ),
        const Divider(height: 1),
        Padding(
          padding: EdgeInsets.fromLTRB(12, 8, 12, 8 + MediaQuery.of(context).viewInsets.bottom),
          child: Row(children: [
            Expanded(child: AppTextField(controller: _ctrl, hint: 'Escribe un mensaje...', textInputAction: TextInputAction.send, onSubmitted: (_) => _send())),
            const SizedBox(width: 8),
            IconButton(icon: const Icon(Icons.send, color: AppColors.brandNavy), onPressed: _send),
          ]),
        ),
      ]),
    );
  }
}
