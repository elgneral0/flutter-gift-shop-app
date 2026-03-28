import 'package:equatable/equatable.dart';

class AddressModel extends Equatable {
  const AddressModel({
    required this.id,
    required this.title,
    required this.fullName,
    required this.phone,
    required this.city,
    required this.area,
    required this.street,
    required this.buildingNumber,
    required this.floorNumber,
    required this.apartmentNumber,
    required this.notes,
    required this.isDefault,
    required this.latitude,
    required this.longitude,
  });

  final String id;
  final String title;
  final String fullName;
  final String phone;
  final String city;
  final String area;
  final String street;
  final String buildingNumber;
  final String floorNumber;
  final String apartmentNumber;
  final String notes;
  final bool isDefault;
  final double latitude;
  final double longitude;

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id']?.toString() ?? '',
      title: json['title']?.toString() ?? '',
      fullName: json['full_name']?.toString() ?? json['fullName']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
      area: json['area']?.toString() ?? '',
      street: json['street']?.toString() ?? '',
      buildingNumber:
          json['building_number']?.toString() ?? json['buildingNumber']?.toString() ?? '',
      floorNumber: json['floor_number']?.toString() ?? json['floorNumber']?.toString() ?? '',
      apartmentNumber:
          json['apartment_number']?.toString() ?? json['apartmentNumber']?.toString() ?? '',
      notes: json['notes']?.toString() ?? '',
      isDefault: json['is_default'] as bool? ?? json['isDefault'] as bool? ?? false,
      latitude: _asDouble(json['latitude']),
      longitude: _asDouble(json['longitude']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'full_name': fullName,
      'phone': phone,
      'city': city,
      'area': area,
      'street': street,
      'building_number': buildingNumber,
      'floor_number': floorNumber,
      'apartment_number': apartmentNumber,
      'notes': notes,
      'is_default': isDefault,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  AddressModel copyWith({
    String? id,
    String? title,
    String? fullName,
    String? phone,
    String? city,
    String? area,
    String? street,
    String? buildingNumber,
    String? floorNumber,
    String? apartmentNumber,
    String? notes,
    bool? isDefault,
    double? latitude,
    double? longitude,
  }) {
    return AddressModel(
      id: id ?? this.id,
      title: title ?? this.title,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      city: city ?? this.city,
      area: area ?? this.area,
      street: street ?? this.street,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      floorNumber: floorNumber ?? this.floorNumber,
      apartmentNumber: apartmentNumber ?? this.apartmentNumber,
      notes: notes ?? this.notes,
      isDefault: isDefault ?? this.isDefault,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        title,
        fullName,
        phone,
        city,
        area,
        street,
        buildingNumber,
        floorNumber,
        apartmentNumber,
        notes,
        isDefault,
        latitude,
        longitude,
      ];
}

double _asDouble(dynamic value) {
  if (value is num) {
    return value.toDouble();
  }

  return double.tryParse(value?.toString() ?? '') ?? 0.0;
}
