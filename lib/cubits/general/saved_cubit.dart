import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../core/utils/data_list_state.dart';
import '../../models/product_model.dart';
import '../../models/saved_model.dart';

class SavedCubit extends Cubit<DataListState<SavedModel>> {
  SavedCubit() : super(const DataListState<SavedModel>());

  Future<void> loadSavedItems({
    List<SavedModel> items = const <SavedModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: items,
        message: items.isEmpty ? 'No saved items found.' : '',
      ),
    );
  }

  void toggleSavedProduct(
    ProductModel product, {
    String userId = '',
  }) {
    final int existingIndex = state.items.indexWhere(
      (SavedModel item) => item.productId == product.id,
    );

    if (existingIndex >= 0) {
      final List<SavedModel> updatedItems = List<SavedModel>.from(state.items)
        ..removeAt(existingIndex);
      emit(
        state.copyWith(
          status: CubitStatus.success,
          items: updatedItems,
          message: 'Item removed from saved list.',
        ),
      );
      return;
    }

    final SavedModel savedItem = SavedModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: product.id,
      userId: userId,
      product: product,
      createdAt: DateTime.now(),
    );

    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: <SavedModel>[...state.items, savedItem],
        message: 'Item saved successfully.',
      ),
    );
  }

  void clearSavedItems() {
    emit(const DataListState<SavedModel>());
  }
}
