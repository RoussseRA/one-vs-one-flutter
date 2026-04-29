import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/auth/auth_state.dart';
import '../../view_status.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/enums/button_type.dart';
import '../../widgets/design_system/feedback/app_snack_bar.dart';
import '../../widgets/design_system/enums/snack_bar_type.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey   = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl  = TextEditingController();
  bool _obscure    = true;

  @override
  void dispose() { _emailCtrl.dispose(); _passCtrl.dispose(); super.dispose(); }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().login(email: _emailCtrl.text.trim(), password: _passCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (ctx, state) {
        if (state.isError) {
          AppSnackBar.show(ctx, message: state.errorMessage ?? 'Error al iniciar sesión', type: SnackBarType.error);
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 32),
                  // Logo
                  Container(width: 52, height: 52, decoration: BoxDecoration(color: AppColors.brandNavy, borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.sports_basketball, color: Colors.white, size: 30)),
                  const SizedBox(height: 24),
                  const TextHeadlineMedium('Bienvenido de vuelta'),
                  const SizedBox(height: 8),
                  TextBodyMedium('Inicia sesión en tu cuenta', color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6)),
                  const SizedBox(height: 32),
                  AppTextField(
                    controller: _emailCtrl,
                    label: 'Correo electrónico',
                    hint: 'tu@email.com',
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    prefixIcon: const Icon(Icons.mail_outline),
                    validator: (v) => (v == null || !v.contains('@')) ? 'Correo inválido' : null,
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _passCtrl,
                    label: 'Contraseña',
                    hint: '••••••••',
                    obscureText: _obscure,
                    textInputAction: TextInputAction.done,
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                      onPressed: () => setState(() => _obscure = !_obscure),
                    ),
                    validator: (v) => (v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null,
                    onSubmitted: (_) => _submit(),
                  ),
                  const SizedBox(height: 8),
                  Align(alignment: Alignment.centerRight,
                    child: TextButton(onPressed: () => context.push(Routes.forgotPassword),
                      child: const TextLabelMedium('¿Olvidaste tu contraseña?'))),
                  const SizedBox(height: 24),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (_, state) => AppButton(
                      text: 'Iniciar sesión',
                      isLoading: state.isLoading,
                      onPressed: _submit,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const TextBodyMedium('¿No tienes cuenta? '),
                    TextButton(onPressed: () => context.go(Routes.register),
                      child: const TextLabelMedium('Regístrate')),
                  ]),
                  const SizedBox(height: 16),
                  Center(child: TextButton(onPressed: () => context.push(Routes.terms),
                    child: const TextBodySmall('Términos y condiciones'))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
