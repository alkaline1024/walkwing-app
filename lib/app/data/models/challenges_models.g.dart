// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenges_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChallengeModel _$ChallengeModelFromJson(Map<String, dynamic> json) =>
    _ChallengeModel(
      apiModel: ChallengePublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$ChallengeModelToJson(_ChallengeModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };
