import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/product_model.dart';

class FeaturedCubit extends Cubit<DataListState<ProductModel>> {
  FeaturedCubit() : super(const DataListState<ProductModel>());

  Future<void> loadFeaturedProducts({
    List<ProductModel> products = const <ProductModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: products,
        message: products.isEmpty ? 'No featured products available.' : '',
      ),
    );
  }

  void clearFeaturedProducts() {
    emit(const DataListState<ProductModel>());
  }
}
