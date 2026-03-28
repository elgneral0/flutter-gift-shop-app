import 'package:equatable/equatable.dart';

class CategoryModel extends Equatable {
  const CategoryModel({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.placeholderColorHex,
    required this.productCount,
    required this.isFeatured,
    required this.isActive,
    required this.sortOrder,
  });

  final String id;
  final String name;
  final String slug;
  final String description;
  final String placeholderColorHex;
  final int productCount;
  final bool isFeatured;
  final bool isActive;
  final int sortOrder;

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      slug: json['slug']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      placeholderColorHex: json['placeholder_color_hex']?.toString() ??
          json['placeholderColorHex']?.toString() ??
          '#E0E0E0',
      productCount: _asInt(json['product_count'] ?? json['productCount']),
      isFeatured: json['is_featured'] as bool? ?? json['isFeatured'] as bool? ?? false,
      isActive: json['is_active'] as bool? ?? json['isActive'] as bool? ?? true,
      sortOrder: _asInt(json['sort_order'] ?? json['sortOrder']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'placeholder_color_hex': placeholderColorHex,
      'product_count': productCount,
      'is_featured': isFeatured,
      'is_active': isActive,
      'sort_order': sortOrder,
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    String? slug,
    String? description,
    String? placeholderColorHex,
    int? productCount,
    bool? isFeatured,
    bool? isActive,
    int? sortOrder,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      placeholderColorHex: placeholderColorHex ?? this.placeholderColorHex,
      productCount: productCount ?? this.productCount,
      isFeatured: isFeatured ?? this.isFeatured,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        slug,
        description,
        placeholderColorHex,
        productCount,
        isFeatured,
        isActive,
        sortOrder,
      ];
}

int _asInt(dynamic value) {
  if (value is num) {
    return value.toInt();
  }

  return int.tryParse(value?.toString() ?? '') ?? 0;
}
