import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/user_model.dart';

class LoginState extends Equatable {
  const LoginState({
    this.status = CubitStatus.initial,
    this.user,
    this.message = '',
    this.isPasswordHidden = true,
    this.rememberMe = false,
  });

  final CubitStatus status;
  final UserModel? user;
  final String message;
  final bool isPasswordHidden;
  final bool rememberMe;

  LoginState copyWith({
    CubitStatus? status,
    UserModel? user,
    bool clearUser = false,
    String? message,
    bool? isPasswordHidden,
    bool? rememberMe,
  }) {
    return LoginState(
      status: status ?? this.status,
      user: clearUser ? null : user ?? this.user,
      message: message ?? this.message,
      isPasswordHidden: isPasswordHidden ?? this.isPasswordHidden,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        user,
        message,
        isPasswordHidden,
        rememberMe,
      ];
}

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }

  void setRememberMe(bool value) {
    emit(state.copyWith(rememberMe: value));
  }

  Future<void> login({
    required String email,
    String phone = '',
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));

    final String firstName =
        email.contains('@') ? email.split('@').first : 'Guest';
    final UserModel user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      firstName: firstName,
      lastName: '',
      email: email,
      phone: phone,
      avatarUrl: '',
      token: 'login-token',
      isVerified: true,
      defaultAddress: null,
      addresses: const [],
    );

    emit(
      state.copyWith(
        status: CubitStatus.success,
        user: user,
        message: 'Login completed successfully.',
      ),
    );
  }

  void logout() {
    emit(const LoginState());
  }
}
