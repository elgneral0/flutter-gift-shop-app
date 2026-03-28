import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/product_model.dart';

class ProductCubit extends Cubit<DataListState<ProductModel>> {
  ProductCubit() : super(const DataListState<ProductModel>());

  Future<void> loadProducts({
    List<ProductModel> products = const <ProductModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: products,
        message: products.isEmpty ? 'No products available.' : '',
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

  void toggleFavorite(String productId) {
    final List<ProductModel> updatedProducts = state.items
        .map(
          (ProductModel product) => product.id == productId
              ? product.copyWith(isFavorite: !product.isFavorite)
              : product,
        )
        .toList(growable: false);

    emit(state.copyWith(items: updatedProducts));
  }

  void clearProducts() {
    emit(const DataListState<ProductModel>());
  }
}
