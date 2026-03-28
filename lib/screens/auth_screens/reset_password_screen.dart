import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../core/utils/cubit_status.dart';
import '../../cubits/services/reset_password_cubit.dart';
import '../../widgets/default_widgets/default_button.dart';
import '../../widgets/default_widgets/default_input.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ResetPasswordCubit>(
      create: (_) => ResetPasswordCubit(),
      child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
        builder: (BuildContext context, ResetPasswordState state) {
          final ResetPasswordCubit cubit = context.read<ResetPasswordCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Reset Password'),
            ),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Text(
                  'Set a New Password',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                DefaultInput(
                  labelText: 'New Password',
                  obscureText: state.isPasswordHidden,
                  suffixIcon: IconButton(
                    onPressed: cubit.togglePasswordVisibility,
                    icon: Icon(
                      state.isPasswordHidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DefaultInput(
                  labelText: 'Confirm Password',
                  obscureText: state.isConfirmPasswordHidden,
                  suffixIcon: IconButton(
                    onPressed: cubit.toggleConfirmPasswordVisibility,
                    icon: Icon(
                      state.isConfirmPasswordHidden
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                DefaultButton(
                  text: 'Reset Password',
                  onPressed: () async {
                    await cubit.resetPassword();
                    if (!context.mounted ||
                        cubit.state.status == CubitStatus.failure) {
                      return;
                    }

                    AppRoutes.pushNamedAndRemoveUntil(context, RouteNames.login);
                  },
                ),
                if (state.message.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 12),
                  Text(
                    state.message,
                    style: TextStyle(
                      color: state.status == CubitStatus.failure
                          ? Theme.of(context).colorScheme.error
                          : Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
