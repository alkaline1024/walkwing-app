// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'campaign_models.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CampaignModel _$CampaignModelFromJson(Map<String, dynamic> json) =>
    _CampaignModel(
      apiModel: CampaignPublicViewWithMeta.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$CampaignModelToJson(_CampaignModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_CampaignMissionModel _$CampaignMissionModelFromJson(
        Map<String, dynamic> json) =>
    _CampaignMissionModel(
      apiModel: CampaignMissionPublicViewWithProgress.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CampaignMissionModelToJson(
        _CampaignMissionModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };

_CampaignTicketModel _$CampaignTicketModelFromJson(Map<String, dynamic> json) =>
    _CampaignTicketModel(
      apiModel: CampaignTicketPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CampaignTicketModelToJson(
        _CampaignTicketModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };

_UserCampaignProgressModel _$UserCampaignProgressModelFromJson(
        Map<String, dynamic> json) =>
    _UserCampaignProgressModel(
      apiModel: UserCampaignProgressPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserCampaignProgressModelToJson(
        _UserCampaignProgressModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };
