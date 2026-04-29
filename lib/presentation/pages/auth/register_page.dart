import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/auth/auth_state.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/feedback/app_snack_bar.dart';
import '../../widgets/design_system/enums/snack_bar_type.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey     = GlobalKey<FormState>();
  final _nameCtrl    = TextEditingController();
  final _emailCtrl   = TextEditingController();
  final _passCtrl    = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscurePass  = true;
  bool _obscureConf  = true;

  @override void dispose() { _nameCtrl.dispose(); _emailCtrl.dispose(); _passCtrl.dispose(); _confirmCtrl.dispose(); super.dispose(); }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().register(name: _nameCtrl.text.trim(), email: _emailCtrl.text.trim(), password: _passCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (ctx, state) {
        if (state.isError) AppSnackBar.show(ctx, message: state.errorMessage ?? 'Error al registrarse', type: SnackBarType.error);
      },
      child: Scaffold(
        appBar: AppBar(title: const TextTitleMedium('Crear cuenta')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                AppTextField(controller: _nameCtrl, label: 'Nombre completo', hint: 'Carlos Jiménez', prefixIcon: const Icon(Icons.person_outline), textInputAction: TextInputAction.next, validator: (v) => (v == null || v.isEmpty) ? 'Campo requerido' : null),
                const SizedBox(height: 16),
                AppTextField(controller: _emailCtrl, label: 'Correo electrónico', hint: 'tu@email.com', keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next, prefixIcon: const Icon(Icons.mail_outline), validator: (v) => (v == null || !v.contains('@')) ? 'Correo inválido' : null),
                const SizedBox(height: 16),
                AppTextField(controller: _passCtrl, label: 'Contraseña', obscureText: _obscurePass, textInputAction: TextInputAction.next, prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(icon: Icon(_obscurePass ? Icons.visibility_outlined : Icons.visibility_off_outlined), onPressed: () => setState(() => _obscurePass = !_obscurePass)), validator: (v) => (v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null),
                const SizedBox(height: 16),
                AppTextField(controller: _confirmCtrl, label: 'Confirmar contraseña', obscureText: _obscureConf, textInputAction: TextInputAction.done, prefixIcon: const Icon(Icons.lock_outline), suffixIcon: IconButton(icon: Icon(_obscureConf ? Icons.visibility_outlined : Icons.visibility_off_outlined), onPressed: () => setState(() => _obscureConf = !_obscureConf)), validator: (v) => v != _passCtrl.text ? 'Las contraseñas no coinciden' : null, onSubmitted: (_) => _submit()),
                const SizedBox(height: 32),
                BlocBuilder<AuthCubit, AuthState>(builder: (_, s) => AppButton(text: 'Crear cuenta', isLoading: s.isLoading, onPressed: _submit)),
                const SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const TextBodyMedium('¿Ya tienes cuenta? '),
                  TextButton(onPressed: () => context.go(Routes.login), child: const TextLabelMedium('Inicia sesión')),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
