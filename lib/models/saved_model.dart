import 'package:equatable/equatable.dart';

import 'product_model.dart';

class SavedModel extends Equatable {
  const SavedModel({
    required this.id,
    required this.productId,
    required this.userId,
    required this.product,
    required this.createdAt,
  });

  final String id;
  final String productId;
  final String userId;
  final ProductModel? product;
  final DateTime? createdAt;

  factory SavedModel.fromJson(Map<String, dynamic> json) {
    return SavedModel(
      id: json['id']?.toString() ?? '',
      productId: json['product_id']?.toString() ?? json['productId']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? json['userId']?.toString() ?? '',
      product: _mapProduct(json['product']),
      createdAt: _asDateTime(json['created_at'] ?? json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'product_id': productId,
      'user_id': userId,
      'product': product?.toJson(),
      'created_at': createdAt?.toIso8601String(),
    };
  }

  SavedModel copyWith({
    String? id,
    String? productId,
    String? userId,
    ProductModel? product,
    DateTime? createdAt,
  }) {
    return SavedModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      userId: userId ?? this.userId,
      product: product ?? this.product,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        productId,
        userId,
        product,
        createdAt,
      ];
}

ProductModel? _mapProduct(dynamic value) {
  if (value is Map<String, dynamic>) {
    return ProductModel.fromJson(value);
  }

  return null;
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
