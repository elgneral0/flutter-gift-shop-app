import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';

class ForgetPasswordState extends Equatable {
  const ForgetPasswordState({
    this.status = CubitStatus.initial,
    this.email = '',
    this.message = '',
  });

  final CubitStatus status;
  final String email;
  final String message;

  ForgetPasswordState copyWith({
    CubitStatus? status,
    String? email,
    String? message,
  }) {
    return ForgetPasswordState(
      status: status ?? this.status,
      email: email ?? this.email,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, email, message];
}

class ForgetPasswordCubit extends Cubit<ForgetPasswordState> {
  ForgetPasswordCubit() : super(const ForgetPasswordState());

  void updateEmail(String email) {
    emit(state.copyWith(email: email));
  }

  Future<void> submit() async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        message: 'Verification code sent successfully.',
      ),
    );
  }

  void reset() {
    emit(const ForgetPasswordState());
  }
}
