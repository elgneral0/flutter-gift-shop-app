import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_state.dart';
import '../../models/user_model.dart';

class AccountCubit extends Cubit<DataState<UserModel>> {
  AccountCubit() : super(const DataState<UserModel>());

  Future<void> loadAccount(UserModel user) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        data: user,
        message: '',
      ),
    );
  }

  void updateAccount(UserModel user) {
    emit(
      state.copyWith(
        status: CubitStatus.success,
        data: user,
        message: 'Account updated successfully.',
      ),
    );
  }

  void clearAccount() {
    emit(const DataState<UserModel>());
  }
}
