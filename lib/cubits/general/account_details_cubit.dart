import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_state.dart';
import '../../models/user_model.dart';

class AccountDetailsCubit extends Cubit<DataState<UserModel>> {
  AccountDetailsCubit() : super(const DataState<UserModel>());

  Future<void> loadAccountDetails(UserModel user) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        data: user,
        message: '',
      ),
    );
  }

  void updateProfile(UserModel user) {
    emit(
      state.copyWith(
        status: CubitStatus.success,
        data: user,
        message: 'Account details updated successfully.',
      ),
    );
  }

  void clear() {
    emit(const DataState<UserModel>());
  }
}
