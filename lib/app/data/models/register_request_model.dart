// To parse this JSON data, do
//
//     final registerRequestModel = registerRequestModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_request_model.freezed.dart';
part 'register_request_model.g.dart';

@freezed
abstract class RegisterRequestModel with _$RegisterRequestModel {
  const factory RegisterRequestModel({
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'password') required String password,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(name: 'birthdate') required DateTime birthdate,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'address') required Address address,
  }) = _RegisterRequestModel;

  factory RegisterRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RegisterRequestModelFromJson(json);
}

@freezed
abstract class Address with _$Address {
  const factory Address({
    @JsonKey(name: 'address_1') required String address1,
    @JsonKey(name: 'address_2') required String address2,
    @JsonKey(name: 'city') required String city,
    @JsonKey(name: 'country') required String country,
    @JsonKey(name: 'state') required String state,
    @JsonKey(name: 'zip_code') required String zipCode,
  }) = _Address;

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);
}
