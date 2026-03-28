import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/category_model.dart';

class CategorySectionState extends Equatable {
  const CategorySectionState({
    this.status = CubitStatus.initial,
    this.categories = const <CategoryModel>[],
    this.selectedCategoryId = '',
    this.message = '',
  });

  final CubitStatus status;
  final List<CategoryModel> categories;
  final String selectedCategoryId;
  final String message;

  CategorySectionState copyWith({
    CubitStatus? status,
    List<CategoryModel>? categories,
    String? selectedCategoryId,
    String? message,
  }) {
    return CategorySectionState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        categories,
        selectedCategoryId,
        message,
      ];
}

class CategorySectionCubit extends Cubit<CategorySectionState> {
  CategorySectionCubit() : super(const CategorySectionState());

  Future<void> loadCategorySections({
    List<CategoryModel> categories = const <CategoryModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));

    final String selectedCategoryId =
        categories.isNotEmpty ? categories.first.id : '';

    emit(
      state.copyWith(
        status: CubitStatus.success,
        categories: categories,
        selectedCategoryId: selectedCategoryId,
        message: categories.isEmpty ? 'No category sections available.' : '',
      ),
    );
  }

  void selectCategory(String categoryId) {
    emit(state.copyWith(selectedCategoryId: categoryId));
  }

  void clearCategorySections() {
    emit(const CategorySectionState());
  }
}
