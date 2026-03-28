import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/category_model.dart';

class CategoriesCubit extends Cubit<DataListState<CategoryModel>> {
  CategoriesCubit() : super(const DataListState<CategoryModel>());

  Future<void> loadCategories({
    List<CategoryModel> categories = const <CategoryModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: categories,
        message: categories.isEmpty ? 'No categories found.' : '',
      ),
    );
  }

  void setCategories(List<CategoryModel> categories) {
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: categories,
        message: '',
      ),
    );
  }

  void clearCategories() {
    emit(const DataListState<CategoryModel>());
  }
}
