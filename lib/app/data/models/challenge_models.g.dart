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
      team: LeaderboardTeamModel.fromJson(json['team'] as Map<String, dynamic>),
      totalSteps: (json['total_steps'] as num).toInt(),
      memberProgresses: (json['member_progresses'] as List<dynamic>)
          .map((e) => LeaderboardMemberProgressModel.fromJson(
              e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ChallengeLeaderboardModelToJson(
        _ChallengeLeaderboardModel instance) =>
    <String, dynamic>{
      'team': instance.team,
      'total_steps': instance.totalSteps,
      'member_progresses': instance.memberProgresses,
    };

_LeaderboardTeamModel _$LeaderboardTeamModelFromJson(
        Map<String, dynamic> json) =>
    _LeaderboardTeamModel(
      id: json['id'] as String,
      name: json['name'] as String,
    );

Map<String, dynamic> _$LeaderboardTeamModelToJson(
        _LeaderboardTeamModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
    };

_LeaderboardMemberProgressModel _$LeaderboardMemberProgressModelFromJson(
        Map<String, dynamic> json) =>
    _LeaderboardMemberProgressModel(
      user: MemberProgressUserModel.fromJson(
          json['user'] as Map<String, dynamic>),
      totalSteps: (json['total_steps'] as num).toInt(),
    );

Map<String, dynamic> _$LeaderboardMemberProgressModelToJson(
        _LeaderboardMemberProgressModel instance) =>
    <String, dynamic>{
      'user': instance.user,
      'total_steps': instance.totalSteps,
    };

_MemberProgressUserModel _$MemberProgressUserModelFromJson(
        Map<String, dynamic> json) =>
    _MemberProgressUserModel(
      username: json['username'] as String,
    );

Map<String, dynamic> _$MemberProgressUserModelToJson(
        _MemberProgressUserModel instance) =>
    <String, dynamic>{
      'username': instance.username,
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

_UserChallengeProgressModel _$UserChallengeProgressModelFromJson(
        Map<String, dynamic> json) =>
    _UserChallengeProgressModel(
      apiModel: UserChallengeProgressPublicView.fromJson(
          json['apiModel'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserChallengeProgressModelToJson(
        _UserChallengeProgressModel instance) =>
    <String, dynamic>{
      'apiModel': instance.apiModel,
    };
