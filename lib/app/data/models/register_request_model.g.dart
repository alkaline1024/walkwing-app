// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RegisterRequestModel _$RegisterRequestModelFromJson(
        Map<String, dynamic> json) =>
    _RegisterRequestModel(
      username: json['username'] as String,
      password: json['password'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      email: json['email'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      gender: json['gender'] as String,
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RegisterRequestModelToJson(
        _RegisterRequestModel instance) =>
    <String, dynamic>{
      'username': instance.username,
      'password': instance.password,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'birthdate': instance.birthdate.toIso8601String(),
      'gender': instance.gender,
      'address': instance.address,
    };

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
      address1: json['address_1'] as String,
      address2: json['address_2'] as String,
      city: json['city'] as String,
      country: json['country'] as String,
      state: json['state'] as String,
      zipCode: json['zip_code'] as String,
    );

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
      'address_1': instance.address1,
      'address_2': instance.address2,
      'city': instance.city,
      'country': instance.country,
      'state': instance.state,
      'zip_code': instance.zipCode,
    };
