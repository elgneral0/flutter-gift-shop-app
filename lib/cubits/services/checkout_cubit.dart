import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/address_model.dart';
import '../../models/cart_model.dart';
import '../../models/order_model.dart';
import '../../models/user_model.dart';

class CheckoutState extends Equatable {
  const CheckoutState({
    this.status = CubitStatus.initial,
    this.items = const <CartModel>[],
    this.selectedAddress,
    this.paymentMethod = 'cash_on_delivery',
    this.notes = '',
    this.order,
    this.message = '',
  });

  final CubitStatus status;
  final List<CartModel> items;
  final AddressModel? selectedAddress;
  final String paymentMethod;
  final String notes;
  final OrderModel? order;
  final String message;

  double get subtotal => items.fold<double>(
        0,
        (double sum, CartModel item) => sum + item.totalPrice,
      );

  CheckoutState copyWith({
    CubitStatus? status,
    List<CartModel>? items,
    AddressModel? selectedAddress,
    bool clearSelectedAddress = false,
    String? paymentMethod,
    String? notes,
    OrderModel? order,
    bool clearOrder = false,
    String? message,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      items: items ?? this.items,
      selectedAddress:
          clearSelectedAddress ? null : selectedAddress ?? this.selectedAddress,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      notes: notes ?? this.notes,
      order: clearOrder ? null : order ?? this.order,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        items,
        selectedAddress,
        paymentMethod,
        notes,
        order,
        message,
      ];
}

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit() : super(const CheckoutState());

  void initializeCheckout({
    List<CartModel> items = const <CartModel>[],
  }) {
    emit(
      state.copyWith(
        status: CubitStatus.success,
        items: items,
        message: '',
      ),
    );
  }

  void selectAddress(AddressModel address) {
    emit(state.copyWith(selectedAddress: address));
  }

  void selectPaymentMethod(String paymentMethod) {
    emit(state.copyWith(paymentMethod: paymentMethod));
  }

  void updateNotes(String notes) {
    emit(state.copyWith(notes: notes));
  }

  Future<void> submitOrder({
    UserModel? user,
  }) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));

    if (state.items.isEmpty) {
      emit(
        state.copyWith(
          status: CubitStatus.failure,
          message: 'Cannot place an order with an empty cart.',
        ),
      );
      return;
    }

    if (state.selectedAddress == null) {
      emit(
        state.copyWith(
          status: CubitStatus.failure,
          message: 'Please select a delivery address.',
        ),
      );
      return;
    }

    final DateTime now = DateTime.now();
    final OrderModel order = OrderModel(
      id: now.millisecondsSinceEpoch.toString(),
      orderNumber: 'QAH-${now.millisecondsSinceEpoch}',
      user: user,
      items: state.items,
      shippingAddress: state.selectedAddress,
      status: 'pending',
      paymentMethod: state.paymentMethod,
      subtotal: state.subtotal,
      deliveryFee: 0,
      discount: 0,
      total: state.subtotal,
      notes: state.notes,
      createdAt: now,
      updatedAt: now,
    );

    emit(
      state.copyWith(
        status: CubitStatus.success,
        order: order,
        message: 'Order placed successfully.',
      ),
    );
  }

  void reset() {
    emit(const CheckoutState());
  }
}
