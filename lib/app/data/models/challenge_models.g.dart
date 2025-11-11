// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'challenge_models.dart';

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

_ChallengeWithJoinedTeamModel _$ChallengeWithJoinedTeamModelFromJson(
        Map<String, dynamic> json) =>
    _ChallengeWithJoinedTeamModel(
      apiModel: ChallengeWithJoinedTeam.fromJson(
          json['apiModel'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$ChallengeWithJoinedTeamModelToJson(
        _ChallengeWithJoinedTeamModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
      'imageUrl': instance.imageUrl,
    };

_ChallengeLeaderboardModel _$ChallengeLeaderboardModelFromJson(
        Map<String, dynamic> json) =>
    _ChallengeLeaderboardModel(
      apiModel: ChallengeTeamProgressPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeLeaderboardModelToJson(
        _ChallengeLeaderboardModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };

_ChallengeClaimRewardResponseModel _$ChallengeClaimRewardResponseModelFromJson(
        Map<String, dynamic> json) =>
    _ChallengeClaimRewardResponseModel(
      apiModel: RewardTier.fromJson(json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeClaimRewardResponseModelToJson(
        _ChallengeClaimRewardResponseModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };

_ChallengeTeamModel _$ChallengeTeamModelFromJson(Map<String, dynamic> json) =>
    _ChallengeTeamModel(
      apiModel: ChallengeTeamPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ChallengeTeamModelToJson(_ChallengeTeamModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };

_MyChallengeProgressSummaryModel _$MyChallengeProgressSummaryModelFromJson(
        Map<String, dynamic> json) =>
    _MyChallengeProgressSummaryModel(
      apiModel: UserChallengeSummary.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyChallengeProgressSummaryModelToJson(
        _MyChallengeProgressSummaryModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };
