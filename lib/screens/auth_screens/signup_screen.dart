import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../core/utils/cubit_status.dart';
import '../../cubits/general/signup_cubit.dart';
import '../../widgets/default_widgets/default_button.dart';
import '../../widgets/default_widgets/default_input.dart';
import '../../widgets/default_widgets/default_phone.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SignupCubit>(
      create: (_) => SignupCubit(),
      child: BlocBuilder<SignupCubit, SignupState>(
        builder: (BuildContext context, SignupState state) {
          final SignupCubit cubit = context.read<SignupCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Signup'),
            ),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Text(
                  'Create Your Account',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 24),
                const DefaultInput(
                  labelText: 'First Name',
                  hintText: 'Enter first name',
                ),
                const SizedBox(height: 16),
                const DefaultInput(
                  labelText: 'Last Name',
                  hintText: 'Enter last name',
                ),
                const SizedBox(height: 16),
                const DefaultInput(
                  labelText: 'Email',
                  hintText: 'Enter email',
                ),
                const SizedBox(height: 16),
                const DefaultPhone(),
                const SizedBox(height: 16),
                DefaultInput(
                  labelText: 'Password',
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
                const SizedBox(height: 12),
                CheckboxListTile(
                  value: state.hasAcceptedTerms,
                  onChanged: (bool? value) {
                    cubit.setTermsAccepted(value ?? false);
                  },
                  contentPadding: EdgeInsets.zero,
                  title: const Text('I accept the terms and conditions'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const SizedBox(height: 16),
                DefaultButton(
                  text: 'Create Account',
                  onPressed: () async {
                    await cubit.signup(
                      firstName: 'Qaser',
                      lastName: 'User',
                      email: 'user@example.com',
                      phone: '+200000000000',
                    );

                    if (!context.mounted ||
                        cubit.state.status == CubitStatus.failure) {
                      return;
                    }

                    AppRoutes.pushNamedAndRemoveUntil(context, RouteNames.home);
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    AppRoutes.pushReplacementNamed(context, RouteNames.login);
                  },
                  child: const Text('Already have an account? Login'),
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
