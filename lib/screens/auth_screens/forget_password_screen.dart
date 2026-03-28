import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../core/utils/cubit_status.dart';
import '../../cubits/services/forget_password_cubit.dart';
import '../../widgets/default_widgets/default_button.dart';
import '../../widgets/default_widgets/default_input.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ForgetPasswordCubit>(
      create: (_) => ForgetPasswordCubit(),
      child: BlocBuilder<ForgetPasswordCubit, ForgetPasswordState>(
        builder: (BuildContext context, ForgetPasswordState state) {
          final ForgetPasswordCubit cubit = context.read<ForgetPasswordCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Forget Password'),
            ),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Text(
                  'Recover Your Account',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Enter your email to receive a verification code.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                DefaultInput(
                  onChanged: cubit.updateEmail,
                  labelText: 'Email',
                  hintText: 'Enter your email',
                ),
                const SizedBox(height: 16),
                DefaultButton(
                  text: 'Send Code',
                  onPressed: () async {
                    await cubit.submit();
                    if (!context.mounted ||
                        cubit.state.status == CubitStatus.failure) {
                      return;
                    }

                    AppRoutes.pushNamed(context, RouteNames.verifyCode);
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
