import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/navigation/routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../cubits/auth/auth_cubit.dart';
import '../../cubits/auth/auth_state.dart';
import '../../../domain/entities/enums/auth_status.dart';
import '../../view_status.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthCubit>().checkSession();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (ctx, state) {
        if (state.status == ViewStatus.loaded) {
          if (state.authStatus == AuthStatus.authenticated) {
            ctx.go(Routes.home);
          } else {
            ctx.go(Routes.login);
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.brandNavy,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 72, height: 72,
                decoration: BoxDecoration(color: AppColors.brandOrange, borderRadius: BorderRadius.circular(16)),
                child: const Icon(Icons.sports_basketball, color: Colors.white, size: 40),
              ),
              const SizedBox(height: 20),
              const Text('ONE VS ONE',
                style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: 4)),
              const SizedBox(height: 48),
              const CircularProgressIndicator(color: AppColors.brandOrange),
            ],
          ),
        ),
      ),
    );
  }
}
