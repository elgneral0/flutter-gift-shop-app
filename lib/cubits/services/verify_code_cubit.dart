import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';

class VerifyCodeState extends Equatable {
  const VerifyCodeState({
    this.status = CubitStatus.initial,
    this.code = '',
    this.isVerified = false,
    this.message = '',
  });

  final CubitStatus status;
  final String code;
  final bool isVerified;
  final String message;

  VerifyCodeState copyWith({
    CubitStatus? status,
    String? code,
    bool? isVerified,
    String? message,
  }) {
    return VerifyCodeState(
      status: status ?? this.status,
      code: code ?? this.code,
      isVerified: isVerified ?? this.isVerified,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, code, isVerified, message];
}

class VerifyCodeCubit extends Cubit<VerifyCodeState> {
  VerifyCodeCubit() : super(const VerifyCodeState());

  void updateCode(String code) {
    emit(state.copyWith(code: code));
  }

  Future<void> verifyCode({
    String expectedCode = '1234',
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));

    final bool isVerified = state.code == expectedCode;
    emit(
      state.copyWith(
        status: isVerified ? CubitStatus.success : CubitStatus.failure,
        isVerified: isVerified,
        message: isVerified
            ? 'Code verified successfully.'
            : 'The verification code is invalid.',
      ),
    );
  }

  void reset() {
    emit(const VerifyCodeState());
  }
}
