import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/cart_model.dart';
import '../../models/product_model.dart';

class CartState extends Equatable {
  const CartState({
    this.status = CubitStatus.initial,
    this.items = const <CartModel>[],
    this.message = '',
    this.subtotal = 0,
    this.total = 0,
    this.totalItems = 0,
  });

  final CubitStatus status;
  final List<CartModel> items;
  final String message;
  final double subtotal;
  final double total;
  final int totalItems;

  CartState copyWith({
    CubitStatus? status,
    List<CartModel>? items,
    String? message,
    double? subtotal,
    double? total,
    int? totalItems,
  }) {
    return CartState(
      status: status ?? this.status,
      items: items ?? this.items,
      message: message ?? this.message,
      subtotal: subtotal ?? this.subtotal,
      total: total ?? this.total,
      totalItems: totalItems ?? this.totalItems,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        items,
        message,
        subtotal,
        total,
        totalItems,
      ];
}

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(const CartState());

  Future<void> loadCart({
    List<CartModel> items = const <CartModel>[],
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    _emitCartState(items: items, status: CubitStatus.success);
  }

  void addToCart(
    ProductModel product, {
    int quantity = 1,
    String selectedColor = '',
    String selectedSize = '',
    String notes = '',
  }) {
    final CartModel cartItem = CartModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      product: product,
      quantity: quantity,
      selectedColor: selectedColor,
      selectedSize: selectedSize,
      unitPrice: product.price,
      totalPrice: product.price * quantity,
      notes: notes,
    );

    _emitCartState(
      items: <CartModel>[...state.items, cartItem],
      status: CubitStatus.success,
      message: 'Item added to cart.',
    );
  }

  void updateQuantity(String cartId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(cartId);
      return;
    }

    final List<CartModel> updatedItems = state.items
        .map(
          (CartModel item) => item.id == cartId
              ? item.copyWith(
                  quantity: quantity,
                  totalPrice: item.unitPrice * quantity,
                )
              : item,
        )
        .toList(growable: false);

    _emitCartState(
      items: updatedItems,
      status: CubitStatus.success,
      message: 'Cart updated successfully.',
    );
  }

  void removeFromCart(String cartId) {
    final List<CartModel> updatedItems = state.items
        .where((CartModel item) => item.id != cartId)
        .toList(growable: false);

    _emitCartState(
      items: updatedItems,
      status: CubitStatus.success,
      message: 'Item removed from cart.',
    );
  }

  void clearCart() {
    emit(const CartState());
  }

  void _emitCartState({
    required List<CartModel> items,
    required CubitStatus status,
    String message = '',
  }) {
    final double subtotal = items.fold<double>(
      0,
      (double sum, CartModel item) => sum + item.totalPrice,
    );
    final int totalItems = items.fold<int>(
      0,
      (int sum, CartModel item) => sum + item.quantity,
    );

    emit(
      state.copyWith(
        status: status,
        items: items,
        subtotal: subtotal,
        total: subtotal,
        totalItems: totalItems,
        message: message,
      ),
    );
  }
}
