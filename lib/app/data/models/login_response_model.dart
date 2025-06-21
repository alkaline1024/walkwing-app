// To parse this JSON data, do
//
//     final loginResponseModel = loginResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_response_model.freezed.dart';
part 'login_response_model.g.dart';

LoginResponseModel loginResponseModelFromJson(String str) =>
    LoginResponseModel.fromJson(json.decode(str) as Map<String, dynamic>);

@freezed
abstract class LoginResponseModel with _$LoginResponseModel {
  const factory LoginResponseModel({
    @JsonKey(name: 'access_token') required String accessToken,
    @JsonKey(name: 'access_token_expires') required DateTime accessTokenExpires,
    @JsonKey(name: 'refresh_token') required String refreshToken,
    @JsonKey(name: 'refresh_token_expires')
    required DateTime refreshTokenExpires,
    @JsonKey(name: 'user_info') required UserInfo userInfo,
  }) = _LoginResponseModel;

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);
}

@freezed
abstract class UserInfo with _$UserInfo {
  const factory UserInfo({
    @JsonKey(name: 'username') required String username,
    @JsonKey(name: 'first_name') required String firstName,
    @JsonKey(name: 'last_name') required String lastName,
    @JsonKey(name: 'is_active') required bool isActive,
    @JsonKey(name: 'id') required String id,
    @JsonKey(name: 'created_date') required DateTime createdDate,
    @JsonKey(name: 'updated_date') required DateTime updatedDate,
    @JsonKey(name: 'address') required Address address,
    @JsonKey(name: 'phone') required String phone,
    @JsonKey(name: 'country_code') required String countryCode,
    @JsonKey(name: 'email') required String email,
    @JsonKey(name: 'gender') required String gender,
    @JsonKey(name: 'birthdate') required DateTime birthdate,
    @JsonKey(name: 'is_completed_signup') required bool isCompletedSignup,
    @JsonKey(name: 'is_verify') required bool isVerify,
    @JsonKey(name: 'last_login_date') required DateTime lastLoginDate,
    @JsonKey(name: 'user_setting') required UserSetting userSetting,
    @JsonKey(name: 'wallet') required String wallet,
    @JsonKey(name: 'health_tracker') required String healthTracker,
  }) = _UserInfo;

  factory UserInfo.fromJson(Map<String, dynamic> json) =>
      _$UserInfoFromJson(json);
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

@freezed
abstract class UserSetting with _$UserSetting {
  const factory UserSetting({
    @JsonKey(name: 'current_event') required CurrentEvent currentEvent,
    @JsonKey(name: 'updated_date') required DateTime updatedDate,
  }) = _UserSetting;

  factory UserSetting.fromJson(Map<String, dynamic> json) =>
      _$UserSettingFromJson(json);
}

@freezed
abstract class CurrentEvent with _$CurrentEvent {
  const factory CurrentEvent({
    @JsonKey(name: 'attr') required String attr,
  }) = _CurrentEvent;

  factory CurrentEvent.fromJson(Map<String, dynamic> json) =>
      _$CurrentEventFromJson(json);
}
