// To parse this JSON data, do
//
//     final userResponseModel = userResponseModelFromJson(jsonString);

import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_response_model.freezed.dart';
part 'user_response_model.g.dart';

@freezed
abstract class UserResponseModel with _$UserResponseModel {
  const factory UserResponseModel({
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
    @JsonKey(name: 'wallet') required String wallet,
    @JsonKey(name: 'health_tracker') required String healthTracker,
    @JsonKey(name: 'user_setting') UserSetting? userSetting,
  }) = _UserResponseModel;

  factory UserResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UserResponseModelFromJson(json);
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
