import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/profile/profile_cubit.dart';
import '../../cubits/profile/profile_state.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});
  @override State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _nameCtrl     = TextEditingController();
  final _bioCtrl      = TextEditingController();
  final _positionCtrl = TextEditingController();
  final _teamCtrl     = TextEditingController();
  final _locationCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileCubit>().state.data;
    if (user != null) {
      _nameCtrl.text     = user.name;
      _bioCtrl.text      = user.bio ?? '';
      _positionCtrl.text = user.position ?? '';
      _teamCtrl.text     = user.team ?? '';
      _locationCtrl.text = user.location ?? '';
    }
  }

  @override void dispose() { _nameCtrl.dispose(); _bioCtrl.dispose(); _positionCtrl.dispose(); _teamCtrl.dispose(); _locationCtrl.dispose(); super.dispose(); }

  void _save() {
    context.read<ProfileCubit>().updateProfile(
      name: _nameCtrl.text.trim(),
      bio: _bioCtrl.text.trim().isEmpty ? null : _bioCtrl.text.trim(),
      position: _positionCtrl.text.trim().isEmpty ? null : _positionCtrl.text.trim(),
      team: _teamCtrl.text.trim().isEmpty ? null : _teamCtrl.text.trim(),
      location: _locationCtrl.text.trim().isEmpty ? null : _locationCtrl.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileCubit, ProfileState>(
      listener: (ctx, s) { if (s.isLoaded) Navigator.of(ctx).pop(); },
      child: Scaffold(
        appBar: AppBar(title: const TextTitleMedium('Editar perfil')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(children: [
            AppTextField(controller: _nameCtrl, label: 'Nombre', prefixIcon: const Icon(Icons.person_outline)),
            const SizedBox(height: 12),
            AppTextField(controller: _bioCtrl, label: 'Biografía', maxLines: 3, hint: 'Cuéntanos sobre ti...'),
            const SizedBox(height: 12),
            AppTextField(controller: _positionCtrl, label: 'Posición', hint: 'PG, SG, SF, PF, C, Coach...', prefixIcon: const Icon(Icons.sports_basketball_outlined)),
            const SizedBox(height: 12),
            AppTextField(controller: _teamCtrl, label: 'Equipo', prefixIcon: const Icon(Icons.group_outlined)),
            const SizedBox(height: 12),
            AppTextField(controller: _locationCtrl, label: 'Ciudad', prefixIcon: const Icon(Icons.location_on_outlined)),
            const SizedBox(height: 24),
            BlocBuilder<ProfileCubit, ProfileState>(builder: (_, s) => AppButton(text: 'Guardar cambios', isLoading: s.isLoading, onPressed: _save)),
          ]),
        ),
      ),
    );
  }
}
