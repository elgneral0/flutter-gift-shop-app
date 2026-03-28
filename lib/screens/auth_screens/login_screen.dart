import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/routes/app_routes.dart';
import '../../core/routes/route_names.dart';
import '../../core/utils/cubit_status.dart';
import '../../cubits/general/login_cubit.dart';
import '../../widgets/default_widgets/default_button.dart';
import '../../widgets/default_widgets/default_input.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<LoginCubit>(
      create: (_) => LoginCubit(),
      child: BlocBuilder<LoginCubit, LoginState>(
        builder: (BuildContext context, LoginState state) {
          final LoginCubit cubit = context.read<LoginCubit>();

          return Scaffold(
            appBar: AppBar(
              title: const Text('Login'),
            ),
            body: ListView(
              padding: const EdgeInsets.all(24),
              children: <Widget>[
                Text(
                  'Welcome Back',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  'Login to continue browsing the store.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 24),
                const DefaultInput(
                  labelText: 'Email',
                  hintText: 'Enter your email',
                ),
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
                const SizedBox(height: 12),
                CheckboxListTile(
                  value: state.rememberMe,
                  onChanged: (bool? value) {
                    cubit.setRememberMe(value ?? false);
                  },
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Remember me'),
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                const SizedBox(height: 16),
                DefaultButton(
                  text: 'Login',
                  onPressed: () async {
                    await cubit.login(email: 'user@example.com');
                    if (!context.mounted) {
                      return;
                    }

                    AppRoutes.pushNamedAndRemoveUntil(context, RouteNames.home);
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () {
                    AppRoutes.pushNamed(context, RouteNames.forgetPassword);
                  },
                  child: const Text('Forgot Password?'),
                ),
                TextButton(
                  onPressed: () {
                    AppRoutes.pushReplacementNamed(context, RouteNames.signup);
                  },
                  child: const Text('Create Account'),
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
