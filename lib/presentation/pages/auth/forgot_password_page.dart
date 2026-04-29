import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/auth/auth_state.dart';
import '../../widgets/design_system/buttons/app_button.dart';
import '../../widgets/design_system/feedback/app_snack_bar.dart';
import '../../widgets/design_system/enums/snack_bar_type.dart';
import '../../widgets/design_system/inputs/app_text_field.dart';
import '../../widgets/design_system/typography/app_text_widgets.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey   = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();

  @override void dispose() { _emailCtrl.dispose(); super.dispose(); }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<AuthCubit>().forgotPassword(email: _emailCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (ctx, state) {
        if (state.isError) {
          AppSnackBar.show(ctx, message: state.errorMessage ?? 'Error', type: SnackBarType.error);
        } else if (state.isLoaded) {
          AppSnackBar.show(ctx, message: 'Correo enviado. Revisa tu bandeja.', type: SnackBarType.success);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const TextTitleMedium('Recuperar contraseña')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TextBodyMedium('Ingresa tu correo y te enviaremos instrucciones para restablecer tu contraseña.'),
                const SizedBox(height: 24),
                AppTextField(controller: _emailCtrl, label: 'Correo electrónico', keyboardType: TextInputType.emailAddress, prefixIcon: const Icon(Icons.mail_outline), validator: (v) => (v == null || !v.contains('@')) ? 'Correo inválido' : null),
                const SizedBox(height: 24),
                BlocBuilder<AuthCubit, AuthState>(builder: (_, s) => AppButton(text: 'Enviar instrucciones', isLoading: s.isLoading, onPressed: _submit)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
