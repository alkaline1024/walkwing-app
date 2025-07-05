// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_token_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RefreshTokenResponseModel _$RefreshTokenResponseModelFromJson(
        Map<String, dynamic> json) =>
    _RefreshTokenResponseModel(
      accessToken: json['access_token'] as String,
      accessTokenExpires:
          DateTime.parse(json['access_token_expires'] as String),
      refreshToken: json['refresh_token'] as String,
      refreshTokenExpires:
          DateTime.parse(json['refresh_token_expires'] as String),
    );

Map<String, dynamic> _$RefreshTokenResponseModelToJson(
        _RefreshTokenResponseModel instance) =>
    <String, dynamic>{
      'access_token': instance.accessToken,
      'access_token_expires': instance.accessTokenExpires.toIso8601String(),
      'refresh_token': instance.refreshToken,
      'refresh_token_expires': instance.refreshTokenExpires.toIso8601String(),
    };
