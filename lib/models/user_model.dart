import 'package:equatable/equatable.dart';

import 'address_model.dart';

class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.avatarUrl,
    required this.token,
    required this.isVerified,
    required this.defaultAddress,
    required this.addresses,
  });

  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String avatarUrl;
  final String token;
  final bool isVerified;
  final AddressModel? defaultAddress;
  final List<AddressModel> addresses;

  String get fullName => '$firstName $lastName'.trim();

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      firstName: json['first_name']?.toString() ?? json['firstName']?.toString() ?? '',
      lastName: json['last_name']?.toString() ?? json['lastName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      avatarUrl: json['avatar_url']?.toString() ?? json['avatarUrl']?.toString() ?? '',
      token: json['token']?.toString() ?? '',
      isVerified: json['is_verified'] as bool? ?? json['isVerified'] as bool? ?? false,
      defaultAddress: _mapAddress(json['default_address'] ?? json['defaultAddress']),
      addresses: _mapAddressList(json['addresses']),
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'avatar_url': avatarUrl,
      'token': token,
      'is_verified': isVerified,
      'default_address': defaultAddress?.toJson(),
      'addresses': addresses.map((AddressModel address) => address.toJson()).toList(),
    };
  }

  UserModel copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phone,
    String? avatarUrl,
    String? token,
    bool? isVerified,
    AddressModel? defaultAddress,
    List<AddressModel>? addresses,
  }) {
    return UserModel(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      token: token ?? this.token,
      isVerified: isVerified ?? this.isVerified,
      defaultAddress: defaultAddress ?? this.defaultAddress,
      addresses: addresses ?? this.addresses,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        id,
        firstName,
        lastName,
        email,
        phone,
        avatarUrl,
        token,
        isVerified,
        defaultAddress,
        addresses,
      ];
}

AddressModel? _mapAddress(dynamic value) {
  if (value is Map<String, dynamic>) {
    return AddressModel.fromJson(value);
  }

  return null;
}

List<AddressModel> _mapAddressList(dynamic value) {
  if (value is! List) {
    return const <AddressModel>[];
  }

  return value
      .whereType<Map<String, dynamic>>()
      .map(AddressModel.fromJson)
      .toList(growable: false);
}
