import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../auth/cubit/auth_cubit.dart';
import '../../auth/cubit/auth_state.dart';
import '../../auth/presentation/auth_gate.dart';
import 'planet_app.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthFailure) debugPrint("Failure: ${state.errMessage}");
        if (state is AuthLoading) debugPrint("Loading");
        if (state is Unauthenticated) debugPrint("unauthenticated");
        if (state is AuthSignedIn) debugPrint("Signed In");
      },
      builder: (context, state) {
        final authCubit = context.read<AuthCubit>();
        return authCubit.isLoggedIn()
            ? PlanetApp()
            : AuthGate(
              onSignIn: () => authCubit.logIn(),
              onSignUp: () => authCubit.signUp(),
            );
      },
    );
  }
}
