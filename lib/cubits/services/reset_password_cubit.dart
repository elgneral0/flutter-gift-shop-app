import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';

class ResetPasswordState extends Equatable {
  const ResetPasswordState({
    this.status = CubitStatus.initial,
    this.resetToken = '',
    this.message = '',
    this.isPasswordHidden = true,
    this.isConfirmPasswordHidden = true,
  });

  final CubitStatus status;
  final String resetToken;
  final String message;
  final bool isPasswordHidden;
  final bool isConfirmPasswordHidden;

  ResetPasswordState copyWith({
    CubitStatus? status,
    String? resetToken,
    String? message,
    bool? isPasswordHidden,
    bool? isConfirmPasswordHidden,
  }) {
    return ResetPasswordState(
      status: status ?? this.status,
      resetToken: resetToken ?? this.resetToken,
      message: message ?? this.message,
      isPasswordHidden: isPasswordHidden ?? this.isPasswordHidden,
      isConfirmPasswordHidden:
          isConfirmPasswordHidden ?? this.isConfirmPasswordHidden,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        resetToken,
        message,
        isPasswordHidden,
        isConfirmPasswordHidden,
      ];
}

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  ResetPasswordCubit() : super(const ResetPasswordState());

  void setResetToken(String resetToken) {
    emit(state.copyWith(resetToken: resetToken));
  }

  void togglePasswordVisibility() {
    emit(state.copyWith(isPasswordHidden: !state.isPasswordHidden));
  }

  void toggleConfirmPasswordVisibility() {
    emit(
      state.copyWith(
        isConfirmPasswordHidden: !state.isConfirmPasswordHidden,
      ),
    );
  }

  Future<void> resetPassword() async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        message: 'Password reset successfully.',
      ),
    );
  }

  void reset() {
    emit(const ResetPasswordState());
  }
}
