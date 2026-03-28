import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';

class ChangePasswordState extends Equatable {
  const ChangePasswordState({
    this.status = CubitStatus.initial,
    this.message = '',
    this.isCurrentPasswordHidden = true,
    this.isNewPasswordHidden = true,
    this.isConfirmPasswordHidden = true,
  });

  final CubitStatus status;
  final String message;
  final bool isCurrentPasswordHidden;
  final bool isNewPasswordHidden;
  final bool isConfirmPasswordHidden;

  ChangePasswordState copyWith({
    CubitStatus? status,
    String? message,
    bool? isCurrentPasswordHidden,
    bool? isNewPasswordHidden,
    bool? isConfirmPasswordHidden,
  }) {
    return ChangePasswordState(
      status: status ?? this.status,
      message: message ?? this.message,
      isCurrentPasswordHidden:
          isCurrentPasswordHidden ?? this.isCurrentPasswordHidden,
      isNewPasswordHidden: isNewPasswordHidden ?? this.isNewPasswordHidden,
      isConfirmPasswordHidden:
          isConfirmPasswordHidden ?? this.isConfirmPasswordHidden,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        message,
        isCurrentPasswordHidden,
        isNewPasswordHidden,
        isConfirmPasswordHidden,
      ];
}

class ChangePasswordCubit extends Cubit<ChangePasswordState> {
  ChangePasswordCubit() : super(const ChangePasswordState());

  void toggleCurrentPasswordVisibility() {
    emit(
      state.copyWith(
        isCurrentPasswordHidden: !state.isCurrentPasswordHidden,
      ),
    );
  }

  void toggleNewPasswordVisibility() {
    emit(
      state.copyWith(
        isNewPasswordHidden: !state.isNewPasswordHidden,
      ),
    );
  }

  void toggleConfirmPasswordVisibility() {
    emit(
      state.copyWith(
        isConfirmPasswordHidden: !state.isConfirmPasswordHidden,
      ),
    );
  }

  Future<void> changePassword() async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        message: 'Password changed successfully.',
      ),
    );
  }

  void reset() {
    emit(const ChangePasswordState());
  }
}
