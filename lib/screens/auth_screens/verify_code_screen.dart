import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../core/utils/cubit_status.dart';
import '../../cubits/services/verify_code_cubit.dart';
import '../../widgets/default_widgets/default_button.dart';
import '../../widgets/default_widgets/default_input.dart';

class VerifyCodeScreen extends StatelessWidget {
  const VerifyCodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VerifyCodeCubit>(
      create: (_) => VerifyCodeCubit(),
      child: BlocBuilder<VerifyCodeCubit, VerifyCodeState>(
        builder: (BuildContext context, VerifyCodeState state) {
          final VerifyCodeCubit cubit = context.read<VerifyCodeCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Verify Code'),
            ),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Text(
                  'Enter Verification Code',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  'Use the code sent to your email or phone.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                DefaultInput(
                  onChanged: cubit.updateCode,
                  keyboardType: TextInputType.number,
                  labelText: 'Code',
                  hintText: 'Enter verification code',
                ),
                const SizedBox(height: 16),
                DefaultButton(
                  text: 'Verify',
                  onPressed: () async {
                    await cubit.verifyCode();
                    if (!context.mounted || !cubit.state.isVerified) {
                      return;
                    }

                    AppRoutes.pushReplacementNamed(
                      context,
                      RouteNames.resetPassword,
                    );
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
