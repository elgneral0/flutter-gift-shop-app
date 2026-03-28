import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/product_model.dart';

abstract class BaseCategoryCubit extends Cubit<DataListState<ProductModel>> {
  BaseCategoryCubit(this.categoryKey)
      : super(const DataListState<ProductModel>());

  final String categoryKey;

  Future<void> loadProducts({
    List<ProductModel> products = const <ProductModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: products,
        message: products.isEmpty ? 'No products found for $categoryKey.' : '',
      ),
    );
  }

  void setProducts(List<ProductModel> products) {
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: products,
        message: '',
      ),
    );
  }

  void clearProducts() {
    emit(const DataListState<ProductModel>());
  }
}
