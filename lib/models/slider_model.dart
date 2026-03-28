import 'package:equatable/equatable.dart';

class SliderModel extends Equatable {
  const SliderModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.placeholderColorHex,
    required this.targetType,
    required this.targetId,
    required this.isActive,
    required this.sortOrder,
  });

  final String id;
  final String title;
  final String subtitle;
  final String buttonText;
  final String placeholderColorHex;
  final String targetType;
  final String targetId;
  final bool isActive;
  final int sortOrder;

  factory SliderModel.fromJson(Map<String, dynamic> json) {
    return SliderModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      subtitle: json['subtitle']?.toString() ?? '',
      buttonText: json['button_text']?.toString() ?? json['buttonText']?.toString() ?? '',
      placeholderColorHex: json['placeholder_color_hex']?.toString() ??
          json['placeholderColorHex']?.toString() ??
          '#E0E0E0',
      targetType: json['target_type']?.toString() ?? json['targetType']?.toString() ?? '',
      targetId: json['target_id']?.toString() ?? json['targetId']?.toString() ?? '',
      isActive: json['is_active'] as bool? ?? json['isActive'] as bool? ?? true,
      sortOrder: _asInt(json['sort_order'] ?? json['sortOrder']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'button_text': buttonText,
      'placeholder_color_hex': placeholderColorHex,
      'target_type': targetType,
      'target_id': targetId,
      'is_active': isActive,
      'sort_order': sortOrder,
    };
  }

  SliderModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? buttonText,
    String? placeholderColorHex,
    String? targetType,
    String? targetId,
    bool? isActive,
    int? sortOrder,
  }) {
    return SliderModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      buttonText: buttonText ?? this.buttonText,
      placeholderColorHex: placeholderColorHex ?? this.placeholderColorHex,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        title,
        subtitle,
        buttonText,
        placeholderColorHex,
        targetType,
        targetId,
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
