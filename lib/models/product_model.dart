import 'package:equatable/equatable.dart';

import 'category_model.dart';
import 'review_model.dart';

class ProductModel extends Equatable {
  const ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.shortDescription,
    required this.sku,
    required this.price,
    required this.oldPrice,
    required this.discountPercentage,
    required this.currency,
    required this.stock,
    required this.rating,
    required this.reviewCount,
    required this.placeholderColorHex,
    required this.category,
    required this.images,
    required this.tags,
    required this.availableSizes,
    required this.availableColors,
    required this.reviews,
    required this.isFeatured,
    required this.isFavorite,
    required this.isAvailable,
  });

  final String id;
  final String name;
  final String description;
  final String shortDescription;
  final String sku;
  final double price;
  final double oldPrice;
  final double discountPercentage;
  final String currency;
  final int stock;
  final double rating;
  final int reviewCount;
  final String placeholderColorHex;
  final CategoryModel? category;
  final List<String> images;
  final List<String> tags;
  final List<String> availableSizes;
  final List<String> availableColors;
  final List<ReviewModel> reviews;
  final bool isFeatured;
  final bool isFavorite;
  final bool isAvailable;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      shortDescription:
          json['short_description']?.toString() ?? json['shortDescription']?.toString() ?? '',
      sku: json['sku']?.toString() ?? '',
      price: _asDouble(json['price']),
      oldPrice: _asDouble(json['old_price'] ?? json['oldPrice']),
      discountPercentage:
          _asDouble(json['discount_percentage'] ?? json['discountPercentage']),
      currency: json['currency']?.toString() ?? 'EGP',
      stock: _asInt(json['stock']),
      rating: _asDouble(json['rating']),
      reviewCount: _asInt(json['review_count'] ?? json['reviewCount']),
      placeholderColorHex: json['placeholder_color_hex']?.toString() ??
          json['placeholderColorHex']?.toString() ??
          '#E0E0E0',
      category: _mapCategory(json['category']),
      images: _mapStringList(json['images']),
      tags: _mapStringList(json['tags']),
      availableSizes: _mapStringList(json['available_sizes'] ?? json['availableSizes']),
      availableColors: _mapStringList(json['available_colors'] ?? json['availableColors']),
      reviews: _mapReviews(json['reviews']),
      isFeatured: json['is_featured'] as bool? ?? json['isFeatured'] as bool? ?? false,
      isFavorite: json['is_favorite'] as bool? ?? json['isFavorite'] as bool? ?? false,
      isAvailable: json['is_available'] as bool? ?? json['isAvailable'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'short_description': shortDescription,
      'sku': sku,
      'price': price,
      'old_price': oldPrice,
      'discount_percentage': discountPercentage,
      'currency': currency,
      'stock': stock,
      'rating': rating,
      'review_count': reviewCount,
      'placeholder_color_hex': placeholderColorHex,
      'category': category?.toJson(),
      'images': images,
      'tags': tags,
      'available_sizes': availableSizes,
      'available_colors': availableColors,
      'reviews': reviews.map((ReviewModel review) => review.toJson()).toList(),
      'is_featured': isFeatured,
      'is_favorite': isFavorite,
      'is_available': isAvailable,
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? description,
    String? shortDescription,
    String? sku,
    double? price,
    double? oldPrice,
    double? discountPercentage,
    String? currency,
    int? stock,
    double? rating,
    int? reviewCount,
    String? placeholderColorHex,
    CategoryModel? category,
    List<String>? images,
    List<String>? tags,
    List<String>? availableSizes,
    List<String>? availableColors,
    List<ReviewModel>? reviews,
    bool? isFeatured,
    bool? isFavorite,
    bool? isAvailable,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      shortDescription: shortDescription ?? this.shortDescription,
      sku: sku ?? this.sku,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      currency: currency ?? this.currency,
      stock: stock ?? this.stock,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      placeholderColorHex: placeholderColorHex ?? this.placeholderColorHex,
      category: category ?? this.category,
      images: images ?? this.images,
      tags: tags ?? this.tags,
      availableSizes: availableSizes ?? this.availableSizes,
      availableColors: availableColors ?? this.availableColors,
      reviews: reviews ?? this.reviews,
      isFeatured: isFeatured ?? this.isFeatured,
      isFavorite: isFavorite ?? this.isFavorite,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        description,
        shortDescription,
        sku,
        price,
        oldPrice,
        discountPercentage,
        currency,
        stock,
        rating,
        reviewCount,
        placeholderColorHex,
        category,
        images,
        tags,
        availableSizes,
        availableColors,
        reviews,
        isFeatured,
        isFavorite,
        isAvailable,
      ];
}

CategoryModel? _mapCategory(dynamic value) {
  if (value is Map<String, dynamic>) {
    return CategoryModel.fromJson(value);
  }

  return null;
}

List<ReviewModel> _mapReviews(dynamic value) {
  if (value is! List) {
    return const <ReviewModel>[];
  }

  return value
      .whereType<Map<String, dynamic>>()
      .map(ReviewModel.fromJson)
      .toList(growable: false);
}

List<String> _mapStringList(dynamic value) {
  if (value is! List) {
    return const <String>[];
  }

  return value.map((dynamic item) => item.toString()).toList(growable: false);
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
