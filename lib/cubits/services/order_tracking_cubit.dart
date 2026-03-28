import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/utils/cubit_status.dart';
import '../../models/order_model.dart';

class OrderTrackingState extends Equatable {
  const OrderTrackingState({
    this.status = CubitStatus.initial,
    this.order,
    this.trackingSteps = const <String>[
      'pending',
      'confirmed',
      'processing',
      'out_for_delivery',
      'delivered',
    ],
    this.currentStep = 0,
    this.message = '',
  });

  final CubitStatus status;
  final OrderModel? order;
  final List<String> trackingSteps;
  final int currentStep;
  final String message;

  OrderTrackingState copyWith({
    CubitStatus? status,
    OrderModel? order,
    bool clearOrder = false,
    List<String>? trackingSteps,
    int? currentStep,
    String? message,
  }) {
    return OrderTrackingState(
      status: status ?? this.status,
      order: clearOrder ? null : order ?? this.order,
      trackingSteps: trackingSteps ?? this.trackingSteps,
      currentStep: currentStep ?? this.currentStep,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        order,
        trackingSteps,
        currentStep,
        message,
      ];
}

class OrderTrackingCubit extends Cubit<OrderTrackingState> {
  OrderTrackingCubit() : super(const OrderTrackingState());

  Future<void> trackOrder(OrderModel order) async {
    emit(state.copyWith(status: CubitStatus.loading, message: ''));
    emit(
      state.copyWith(
        status: CubitStatus.success,
        order: order,
        currentStep: _resolveStepIndex(order.status),
        message: '',
      ),
    );
  }

  void updateOrderStatus(String status) {
    final OrderModel? currentOrder = state.order;
    if (currentOrder == null) {
      return;
    }

    final OrderModel updatedOrder = currentOrder.copyWith(
      status: status,
      updatedAt: DateTime.now(),
    );

    emit(
      state.copyWith(
        status: CubitStatus.success,
        order: updatedOrder,
        currentStep: _resolveStepIndex(status),
        message: 'Tracking status updated.',
      ),
    );
  }

  void clearTracking() {
    emit(const OrderTrackingState());
  }

  int _resolveStepIndex(String status) {
    final int index = state.trackingSteps.indexOf(status);
    return index >= 0 ? index : 0;
  }
}
