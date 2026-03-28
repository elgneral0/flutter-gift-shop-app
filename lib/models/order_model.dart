import 'package:equatable/equatable.dart';

import 'address_model.dart';
import 'cart_model.dart';
import 'user_model.dart';

class OrderModel extends Equatable {
  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.user,
    required this.items,
    required this.shippingAddress,
    required this.status,
    required this.paymentMethod,
    required this.subtotal,
    required this.deliveryFee,
    required this.discount,
    required this.total,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final String orderNumber;
  final UserModel? user;
  final List<CartModel> items;
  final AddressModel? shippingAddress;
  final String status;
  final String paymentMethod;
  final double subtotal;
  final double deliveryFee;
  final double discount;
  final double total;
  final String notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id']?.toString() ?? '',
      orderNumber: json['order_number']?.toString() ?? json['orderNumber']?.toString() ?? '',
      user: _mapUser(json['user']),
      items: _mapItems(json['items']),
      shippingAddress: _mapAddress(json['shipping_address'] ?? json['shippingAddress']),
      status: json['status']?.toString() ?? '',
      paymentMethod:
          json['payment_method']?.toString() ?? json['paymentMethod']?.toString() ?? '',
      subtotal: _asDouble(json['subtotal']),
      deliveryFee: _asDouble(json['delivery_fee'] ?? json['deliveryFee']),
      discount: _asDouble(json['discount']),
      total: _asDouble(json['total']),
      notes: json['notes']?.toString() ?? '',
      createdAt: _asDateTime(json['created_at'] ?? json['createdAt']),
      updatedAt: _asDateTime(json['updated_at'] ?? json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'order_number': orderNumber,
      'user': user?.toJson(),
      'items': items.map((CartModel item) => item.toJson()).toList(),
      'shipping_address': shippingAddress?.toJson(),
      'status': status,
      'payment_method': paymentMethod,
      'subtotal': subtotal,
      'delivery_fee': deliveryFee,
      'discount': discount,
      'total': total,
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  OrderModel copyWith({
    String? id,
    String? orderNumber,
    UserModel? user,
    List<CartModel>? items,
    AddressModel? shippingAddress,
    String? status,
    String? paymentMethod,
    double? subtotal,
    double? deliveryFee,
    double? discount,
    double? total,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return OrderModel(
      id: id ?? this.id,
      orderNumber: orderNumber ?? this.orderNumber,
      user: user ?? this.user,
      items: items ?? this.items,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      subtotal: subtotal ?? this.subtotal,
      deliveryFee: deliveryFee ?? this.deliveryFee,
      discount: discount ?? this.discount,
      total: total ?? this.total,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        orderNumber,
        user,
        items,
        shippingAddress,
        status,
        paymentMethod,
        subtotal,
        deliveryFee,
        discount,
        total,
        notes,
        createdAt,
        updatedAt,
      ];
}

UserModel? _mapUser(dynamic value) {
  if (value is Map<String, dynamic>) {
    return UserModel.fromJson(value);
  }

  return null;
}

AddressModel? _mapAddress(dynamic value) {
  if (value is Map<String, dynamic>) {
    return AddressModel.fromJson(value);
  }

  return null;
}

List<CartModel> _mapItems(dynamic value) {
  if (value is! List) {
    return const <CartModel>[];
  }

  return value
      .whereType<Map<String, dynamic>>()
      .map(CartModel.fromJson)
      .toList(growable: false);
}

double _asDouble(dynamic value) {
  if (value is num) {
    return value.toDouble();
  }

  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}

DateTime? _asDateTime(dynamic value) {
  if (value == null) {
    return null;
  }

  if (value is DateTime) {
    return value;
  }

  return DateTime.tryParse(value.toString());
}
