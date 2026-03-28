import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/user_model.dart';

class SignupState extends Equatable {
  const SignupState({
    this.status = CubitStatus.initial,
    this.user,
    this.message = '',
    this.isPasswordHidden = true,
    this.isConfirmPasswordHidden = true,
    this.hasAcceptedTerms = false,
  });

  final CubitStatus status;
  final UserModel? user;
  final String message;
  final bool isPasswordHidden;
  final bool isConfirmPasswordHidden;
  final bool hasAcceptedTerms;

  SignupState copyWith({
    CubitStatus? status,
    UserModel? user,
    bool clearUser = false,
    String? message,
    bool? isPasswordHidden,
    bool? isConfirmPasswordHidden,
    bool? hasAcceptedTerms,
  }) {
    return SignupState(
      status: status ?? this.status,
      user: clearUser ? null : user ?? this.user,
      message: message ?? this.message,
      isPasswordHidden: isPasswordHidden ?? this.isPasswordHidden,
      isConfirmPasswordHidden:
          isConfirmPasswordHidden ?? this.isConfirmPasswordHidden,
      hasAcceptedTerms: hasAcceptedTerms ?? this.hasAcceptedTerms,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        user,
        message,
        isPasswordHidden,
        isConfirmPasswordHidden,
        hasAcceptedTerms,
      ];
}

class SignupCubit extends Cubit<SignupState> {
  SignupCubit() : super(const SignupState());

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

  void setTermsAccepted(bool value) {
    emit(state.copyWith(hasAcceptedTerms: value));
  }

  Future<void> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));

    if (!state.hasAcceptedTerms) {
      emit(
        state.copyWith(
          status: CubitStatus.failure,
          message: 'Please accept the terms and conditions.',
        ),
      );
      return;
    }

    final UserModel user = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      firstName: firstName,
      lastName: lastName,
      email: email,
      phone: phone,
      avatarUrl: '',
      token: 'signup-token',
      isVerified: false,
      defaultAddress: null,
      addresses: const [],
    );

    emit(
      state.copyWith(
        status: CubitStatus.success,
        user: user,
        message: 'Signup completed successfully.',
      ),
    );
  }

  void reset() {
    emit(const SignupState());
  }
}
