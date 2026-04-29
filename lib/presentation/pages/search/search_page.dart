import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/search/search_cubit.dart';
import '../../cubits/search/search_state.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});
  @override State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _ctrl = TextEditingController();

  @override void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: AppTextField(
          controller: _ctrl,
          hint: 'Buscar jugadores, scouts, coaches...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: ValueListenableBuilder(
            valueListenable: _ctrl,
            builder: (_, v, __) => v.text.isNotEmpty
                ? IconButton(icon: const Icon(Icons.clear), onPressed: () { _ctrl.clear(); context.read<SearchCubit>().clear(); })
                : const SizedBox.shrink(),
          ),
          onChanged: (q) => context.read<SearchCubit>().search(q),
          autofocus: true,
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (_, state) {
          if (state.isInitial) return const Center(child: TextBodyMedium('Busca jugadores, equipos o scouts'));
          if (state.isLoading) return const Center(child: CircularProgressIndicator());
          if (state.isError) return Center(child: TextBodyMedium(state.errorMessage ?? 'Error'));
          final users = state.data ?? [];
          if (users.isEmpty) return const Center(child: TextBodyMedium('Sin resultados'));
          return ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: users.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (_, i) {
              final u = users[i];
              return ListTile(
                leading: CircleAvatar(
                  backgroundColor: AppColors.brandNavy,
                  backgroundImage: u.avatarUrl != null ? NetworkImage(u.avatarUrl!) : null,
                  child: u.avatarUrl == null ? Text(u.name[0], style: const TextStyle(color: Colors.white)) : null,
                ),
                title: TextTitleSmall(u.name),
                subtitle: TextBodySmall(u.position ?? u.username),
                trailing: u.isVerified ? const Icon(Icons.verified, color: AppColors.brandNavy, size: 16) : null,
                onTap: () => context.push(Routes.profilePath(u.id)),
              );
            },
          );
        },
      ),
    );
  }
}
