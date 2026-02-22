import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

part 'activity_model.freezed.dart';
part 'activity_model.g.dart';

enum ActivityStatus {
  upcoming,
  ongoing,
  ended,
}

class ActivityProgress {
  final int completedSteps;
  final int totalSteps;

  ActivityProgress({
    required this.completedSteps,
    required this.totalSteps,
  });

  double get progressPercentage =>
      totalSteps > 0 ? (completedSteps / totalSteps) * 100 : 0;
}

// ! =================== Campaign Model ====================

@freezed
abstract class ActivityModel with _$ActivityModel {
  const factory ActivityModel({
    required Activity apiModel,
  }) = _ActivityModel;

  factory ActivityModel.fromJson(Map<String, dynamic> json) =>
      _$ActivityModelFromJson(json);

  factory ActivityModel.fromApiModel(Activity apiModel) {
    return ActivityModel(
      apiModel: apiModel,
    );
  }
}

/// Extension to provide convenient access to Activity properties
extension ActivityModelExtension on ActivityModel {
  /// Get the underlying Activity API model
  Activity get api => apiModel;

  /// Convenience getters to access Activity properties directly
  String get id => apiModel.id;
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();

  ActivityType get type => apiModel.type;
  ActivityStatus? get status => switch (apiModel.activityStatus) {
        ActivityActivityStatus.upcoming => ActivityStatus.upcoming,
        ActivityActivityStatus.ongoing => ActivityStatus.ongoing,
        ActivityActivityStatus.ended => ActivityStatus.ended,
        _ => null,
      };

  LocationModel get location => LocationModel.fromApiModel(apiModel.location);

  DateTime get startedDate => apiModel.startedDate.toLocal();
  DateTime get endedDate => apiModel.endedDate.toLocal();

  String? get imageUrl {
    if (apiModel.type == ActivityType.campaign) {
      return ApiUrlHelper.getCampaignImageUrl(apiModel.id);
    } else if (apiModel.type == ActivityType.challenge) {
      return ApiUrlHelper.getChallengeImageUrl(apiModel.id);
    } else {
      return null;
    }
  }

  ActivityCampaignMeta? get campaignMeta => apiModel.campaignMeta != null
      ? ActivityCampaignMeta.fromJson(
          apiModel.campaignMeta as Map<String, dynamic>)
      : null;

  ActivityChallengeMeta? get challengeMeta => apiModel.challengeMeta != null
      ? ActivityChallengeMeta.fromJson(
          apiModel.challengeMeta as Map<String, dynamic>)
      : null;

  CampaignType? get campaignType => campaignMeta?.campaignType != null
      ? switch (campaignMeta!.campaignType) {
          ActivityCampaignMetaCampaignType.missionWalk =>
            CampaignType.missionWalk,
          ActivityCampaignMetaCampaignType.tripWalk => CampaignType.tripWalk,
          ActivityCampaignMetaCampaignType.cityWalk => CampaignType.cityWalk,
          _ => null,
        }
      : null;

  dynamic get campaignTicketTag => campaignMeta?.ticketTag;
  
  ActivityProgress? get progress {
    if (campaignMeta != null) {
      return ActivityProgress(
        completedSteps: campaignMeta!.completedMission,
        totalSteps: campaignMeta!.totalRequiredToCompleteMission,
      );
    }
    return null;
  }
}
