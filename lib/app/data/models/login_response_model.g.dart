// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LoginResponseModel _$LoginResponseModelFromJson(Map<String, dynamic> json) =>
    _LoginResponseModel(
      accessToken: json['access_token'] as String,
      accessTokenExpires:
          DateTime.parse(json['access_token_expires'] as String),
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpires:
          DateTime.parse(json['refresh_token_expires'] as String),
      userInfo: UserInfo.fromJson(json['user_info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LoginResponseModelToJson(_LoginResponseModel instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'access_token_expires': instance.accessTokenExpires.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_token_expires': instance.refreshTokenExpires.toIso8601String(),
      'user_info': instance.userInfo,
    };

_UserInfo _$UserInfoFromJson(Map<String, dynamic> json) => _UserInfo(
      username: json['username'] as String,
      firstName: json['first_name'] as String,
      lastName: json['last_name'] as String,
      isActive: json['is_active'] as bool,
      id: json['id'] as String,
      createdDate: DateTime.parse(json['created_date'] as String),
      updatedDate: DateTime.parse(json['updated_date'] as String),
      address: Address.fromJson(json['address'] as Map<String, dynamic>),
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      email: json['email'] as String,
      gender: json['gender'] as String,
      birthdate: DateTime.parse(json['birthdate'] as String),
      isCompletedSignup: json['is_completed_signup'] as bool,
      isVerify: json['is_verify'] as bool,
      lastLoginDate: DateTime.parse(json['last_login_date'] as String),
      userSetting:
          UserSetting.fromJson(json['user_setting'] as Map<String, dynamic>),
      wallet: json['wallet'] as String,
      healthTracker: json['health_tracker'] as String,
    );

Map<String, dynamic> _$UserInfoToJson(_UserInfo instance) => <String, dynamic>{
      'username': instance.username,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'is_active': instance.isActive,
      'id': instance.id,
      'created_date': instance.createdDate.toIso8601String(),
      'updated_date': instance.updatedDate.toIso8601String(),
      'address': instance.address,
      'phone': instance.phone,
      'country_code': instance.countryCode,
      'email': instance.email,
      'gender': instance.gender,
      'birthdate': instance.birthdate.toIso8601String(),
      'is_completed_signup': instance.isCompletedSignup,
      'is_verify': instance.isVerify,
      'last_login_date': instance.lastLoginDate.toIso8601String(),
      'user_setting': instance.userSetting,
      'wallet': instance.wallet,
      'health_tracker': instance.healthTracker,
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

_UserSetting _$UserSettingFromJson(Map<String, dynamic> json) => _UserSetting(
      currentEvent:
          CurrentEvent.fromJson(json['current_event'] as Map<String, dynamic>),
      updatedDate: DateTime.parse(json['updated_date'] as String),
    );

Map<String, dynamic> _$UserSettingToJson(_UserSetting instance) =>
    <String, dynamic>{
      'current_event': instance.currentEvent,
      'updated_date': instance.updatedDate.toIso8601String(),
    };

_CurrentEvent _$CurrentEventFromJson(Map<String, dynamic> json) =>
    _CurrentEvent(
      attr: json['attr'] as String,
    );

Map<String, dynamic> _$CurrentEventToJson(_CurrentEvent instance) =>
    <String, dynamic>{
      'attr': instance.attr,
    };
