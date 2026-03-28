import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/product_model.dart';

class CategoryProductsState extends Equatable {
  const CategoryProductsState({
    this.status = CubitStatus.initial,
    this.categoryId = '',
    this.products = const <ProductModel>[],
    this.message = '',
  });

  final CubitStatus status;
  final String categoryId;
  final List<ProductModel> products;
  final String message;

  CategoryProductsState copyWith({
    CubitStatus? status,
    String? categoryId,
    List<ProductModel>? products,
    String? message,
  }) {
    return CategoryProductsState(
      status: status ?? this.status,
      categoryId: categoryId ?? this.categoryId,
      products: products ?? this.products,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        categoryId,
        products,
        message,
      ];
}

class CategoryProductsCubit extends Cubit<CategoryProductsState> {
  CategoryProductsCubit() : super(const CategoryProductsState());

  Future<void> loadCategoryProducts({
    required String categoryId,
    List<ProductModel> products = const <ProductModel>[],
  }) async {
    emit(
      state.copyWith(
        status: CubitStatus.loading,
        categoryId: categoryId,
        message: '',
      ),
    );
    emit(
      state.copyWith(
        status: CubitStatus.success,
        categoryId: categoryId,
        products: products,
        message: products.isEmpty ? 'No products found for this category.' : '',
      ),
    );
  }

  void clearProducts() {
    emit(const CategoryProductsState());
  }
}
