// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserInfoModel _$UserInfoModelFromJson(Map<String, dynamic> json) =>
    _UserInfoModel(
      id: json['id'] as String,
      username: json['username'] as String,
      isActive: json['isActive'] as bool,
      email: json['email'] as String,
    );

Map<String, dynamic> _$UserInfoModelToJson(_UserInfoModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'isActive': instance.isActive,
      'email': instance.email,
    };
