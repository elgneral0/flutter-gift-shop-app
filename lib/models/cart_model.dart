import 'package:equatable/equatable.dart';

import 'product_model.dart';

class CartModel extends Equatable {
  const CartModel({
    required this.id,
    required this.product,
    required this.quantity,
    required this.selectedColor,
    required this.selectedSize,
    required this.unitPrice,
    required this.totalPrice,
    required this.notes,
  });

  final String id;
  final ProductModel? product;
  final int quantity;
  final String selectedColor;
  final String selectedSize;
  final double unitPrice;
  final double totalPrice;
  final String notes;

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id']?.toString() ?? '',
      product: _mapProduct(json['product']),
      quantity: _asInt(json['quantity']),
      selectedColor:
          json['selected_color']?.toString() ?? json['selectedColor']?.toString() ?? '',
      selectedSize: json['selected_size']?.toString() ?? json['selectedSize']?.toString() ?? '',
      unitPrice: _asDouble(json['unit_price'] ?? json['unitPrice']),
      totalPrice: _asDouble(json['total_price'] ?? json['totalPrice']),
      notes: json['notes']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'product': product?.toJson(),
      'quantity': quantity,
      'selected_color': selectedColor,
      'selected_size': selectedSize,
      'unit_price': unitPrice,
      'total_price': totalPrice,
      'notes': notes,
    };
  }

  CartModel copyWith({
    String? id,
    ProductModel? product,
    int? quantity,
    String? selectedColor,
    String? selectedSize,
    double? unitPrice,
    double? totalPrice,
    String? notes,
  }) {
    return CartModel(
      id: id ?? this.id,
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      selectedColor: selectedColor ?? this.selectedColor,
      selectedSize: selectedSize ?? this.selectedSize,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      notes: notes ?? this.notes,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        product,
        quantity,
        selectedColor,
        selectedSize,
        unitPrice,
        totalPrice,
        notes,
      ];
}

ProductModel? _mapProduct(dynamic value) {
  if (value is Map<String, dynamic>) {
    return ProductModel.fromJson(value);
  }

  return null;
}

double _asDouble(dynamic value) {
  if (value is num) {
    return value.toDouble();
  }

  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}

int _asInt(dynamic value) {
  if (value is num) {
    return value.toInt();
  }

  return int.tryParse(value?.toString() ?? '') ?? 0;
}
