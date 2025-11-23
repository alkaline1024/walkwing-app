import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'challenge_models.freezed.dart';
part 'challenge_models.g.dart';

/// Extension to handle localized names from API models
///
/// This extension works with the API models that return `name` and `description` as `Object` type.
/// The API is designed to handle localized content with language keys (en, th, zh, ms).
///
/// Usage examples:
///
/// 1. In UI widgets, use the extension method:
///    ```dart
///    Text(shop.name.getLocalizedName())
///    ```
///
/// 2. For programmatic access with a specific locale:
///    ```dart
///    String name = shop.name.getLocalizedNameByLocale('th');
///    ```
///
/// 3. The system automatically uses Get.deviceLocale to determine the user's language preference.
///
/// 4. API response example:
///    ```json
///    {
///      "name": {
///        "en": "Coffee Shop",
///        "th": "ร้านกาแฟ",
///        "zh": "咖啡店",
///        "ms": "Kedai Kopi"
///      }
///    }
///

extension LocalizedNameExtension on Object {
  String getLocalizedName() {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;
      final locale = Get.locale?.languageCode ?? 'en';

      // Try to get the localized name based on device locale
      switch (locale) {
        case 'th':
          return map['th']?.toString() ?? map['en']?.toString() ?? '';
        case 'zh':
          return map['zh']?.toString() ?? map['en']?.toString() ?? '';
        case 'ms':
          return map['ms']?.toString() ?? map['en']?.toString() ?? '';
        case 'en':
        default:
          return map['en']?.toString() ?? '';
      }
    }

    // Fallback to string representation
    return toString();
  }

  String getLocalizedNameByLocale(String locale) {
    if (this is Map<String, dynamic>) {
      final map = this as Map<String, dynamic>;

      switch (locale) {
        case 'th':
          return map['th']?.toString() ?? map['en']?.toString() ?? '';
        case 'zh':
          return map['zh']?.toString() ?? map['en']?.toString() ?? '';
        case 'ms':
          return map['ms']?.toString() ?? map['en']?.toString() ?? '';
        case 'en':
        default:
          return map['en']?.toString() ?? '';
      }
    }

    return toString();
  }
}

//-------------------------- Challenge Model-----------------------------
/// Challenge model that composes the swagger `ChallengePublicView` and
/// adds a few convenience fields (e.g., computed image URL).
@freezed
abstract class ChallengeModel with _$ChallengeModel {
  const factory ChallengeModel({
    required ChallengePublicView apiModel,
    required String imageUrl,
  }) = _ChallengeModel;

  factory ChallengeModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeModelFromJson(json);

  /// Factory to create from API model and compute image URL
  factory ChallengeModel.fromApiModel(ChallengePublicView apiModel) {
    final challengeId = apiModel.id;
    return ChallengeModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getChallengeImageUrl(challengeId),
    );
  }
}

/// Convenience accessors for UI and filtering
extension ChallengeModelExtension on ChallengeModel {
  // Underlying API model
  ChallengePublicView get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;

  // Localized fields
  String get name => apiModel.name.getLocalizedName();

  /// Status
  String get challengeStatus =>
      apiModel.challengeStatus as String? ?? 'unknown';
  bool get isOngoing => challengeStatus.toLowerCase() == 'ongoing';
  bool get isUpcoming => challengeStatus.toLowerCase() == 'upcoming';
  bool get isEnded => challengeStatus.toLowerCase() == 'ended';
}

//-------------------------- Challenge With Joined Team Model-----------------------------
/// Challenge with joined team model that composes the swagger `ChallengeWithJoinedTeam`.
/// This is used when fetching the challenge along with the user's joined team info.
@freezed
abstract class ChallengeWithJoinedTeamModel
    with _$ChallengeWithJoinedTeamModel {
  const factory ChallengeWithJoinedTeamModel({
    required ChallengeWithJoinedTeam apiModel,
    required String imageUrl,
  }) = _ChallengeWithJoinedTeamModel;

  factory ChallengeWithJoinedTeamModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeWithJoinedTeamModelFromJson(json);

  /// Factory to create from API model and compute image URL
  factory ChallengeWithJoinedTeamModel.fromApiModel(
    ChallengeWithJoinedTeam apiModel,
  ) {
    final challengeId = apiModel.id;
    return ChallengeWithJoinedTeamModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getChallengeImageUrl(challengeId),
    );
  }
}

/// Convenience accessors for UI
extension ChallengeWithJoinedTeamModelExtension
    on ChallengeWithJoinedTeamModel {
  // Underlying API model
  ChallengeWithJoinedTeam get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;

  // Localized fields
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();

  // Slug
  String get slug => apiModel.slug;

  // Additional reward info
  String get additionalRewardInfo =>
      apiModel.additionalRewardInfo.getLocalizedName();

  // Dates
  DateTime get registrationStartedDate => apiModel.registrationStartedDate;
  DateTime get registrationEndedDate => apiModel.registrationEndedDate;
  DateTime get challengeStartedDate => apiModel.challengeStartedDate;
  DateTime get challengeEndedDate => apiModel.challengeEndedDate;

  // Location
  Location? get location => apiModel.location;

  double? get locationLatitude => location?.latitude as double?;
  double? get locationLongitude => location?.longitude as double?;
  String? get locationAddress => location?.address as String?;
  double? get locationRadius => location?.radius as double?;
  String? get locationUrl => location?.locationUrl as String?;

  // Reward tiers
  List<RewardTier> get rewardTiers => apiModel.rewardTiers;

  // Status
  bool get isJoined => apiModel.joinedTeam != null;

  // Challenge status
  /// Status
  String get challengeStatus =>
      apiModel.challengeStatus as String? ?? 'unknown';
  bool get isOngoing => challengeStatus.toLowerCase() == 'ongoing';
  bool get isUpcoming => challengeStatus.toLowerCase() == 'upcoming';
  bool get isEnded => challengeStatus.toLowerCase() == 'ended';
}

//-------------------------- Challenge Leaderboard Models-----------------------------
/// Challenge leaderboard model that composes the swagger `ChallengeLeaderboardPublicView`.
@freezed
// ignore: freezed_missing_private_empty_constructor
abstract class ChallengeLeaderboardModel with _$ChallengeLeaderboardModel {
  const factory ChallengeLeaderboardModel({
    required ChallengeTeamProgressPublicView apiModel,
  }) = _ChallengeLeaderboardModel;

  factory ChallengeLeaderboardModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeLeaderboardModelFromJson(json);

  /// Factory to create from API model
  factory ChallengeLeaderboardModel.fromApiModel(
    ChallengeTeamProgressPublicView apiModel,
  ) {
    return ChallengeLeaderboardModel(
      apiModel: apiModel,
    );
  }
}

/// Convenience accessors for UI
extension ChallengeLeaderboardModelExtension on ChallengeLeaderboardModel {
  // Underlying API model
  ChallengeTeamProgressPublicView get api => apiModel;

  // Basic identifiers
  String get teamId => apiModel.team.id;

  // Localized fields
  String get teamName => apiModel.team.name;

  // Total steps
  int get totalSteps => apiModel.totalSteps as int? ?? 0;

  // Total members
  int get totalMembers => apiModel.totalMembers as int? ?? 0;

  // Top member progresses
  List<UserChallengeProgressPublicView> get topMemberProgresses {
    final top = apiModel.topMembers;
    if (top == null) return <UserChallengeProgressPublicView>[];

    // Otherwise treat as a dynamic/list of maps and convert via fromJson
    return (top as List<dynamic>).map<UserChallengeProgressPublicView>((e) {
      if (e is UserChallengeProgressPublicView) return e;
      if (e is Map<String, dynamic>) {
        return UserChallengeProgressPublicView.fromJson(e);
      }
      // Fallback: try to convert to Map then parse
      return UserChallengeProgressPublicView.fromJson(
        Map<String, dynamic>.from(e as Map),
      );
    }).toList();
  }
}

/// Claim reward response model that composes the swagger `RewardTier`.
@freezed
abstract class ChallengeClaimRewardResponseModel
    with _$ChallengeClaimRewardResponseModel {
  const factory ChallengeClaimRewardResponseModel({
    required RewardTier apiModel,
  }) = _ChallengeClaimRewardResponseModel;

  factory ChallengeClaimRewardResponseModel.fromJson(
          Map<String, dynamic> json) =>
      _$ChallengeClaimRewardResponseModelFromJson(json);

  factory ChallengeClaimRewardResponseModel.fromApiModel(
    RewardTier apiModel,
  ) {
    return ChallengeClaimRewardResponseModel(
      apiModel: apiModel,
    );
  }
}

/// Convenience accessors for UI
extension ChallengeClaimRewardResponseModelExtension
    on ChallengeClaimRewardResponseModel {
  // Underlying API model
  RewardTier get api => apiModel;

  // Reward tier info
  double get rankFromPercent => apiModel.rankFromPercent;
  double get rankToPercent => apiModel.rankToPercent;
  int get rollAmount => apiModel.rollAmount;
}

//-------------------------- Challenge Team Model-----------------------------
/// Challenge team model that composes the swagger `ChallengeTeamPublicView`.
/// This is used when fetching the list of teams in a challenge.
@freezed
abstract class ChallengeTeamModel with _$ChallengeTeamModel {
  const factory ChallengeTeamModel({
    required ChallengeTeamPublicView apiModel,
  }) = _ChallengeTeamModel;

  factory ChallengeTeamModel.fromJson(Map<String, dynamic> json) =>
      _$ChallengeTeamModelFromJson(json);

  /// Factory to create from API model
  factory ChallengeTeamModel.fromApiModel(ChallengeTeamPublicView apiModel) {
    return ChallengeTeamModel(
      apiModel: apiModel,
    );
  }
}

/// Convenience accessors for UI and filtering
extension ChallengeTeamModelExtension on ChallengeTeamModel {
  // Underlying API model
  ChallengeTeamPublicView get api => apiModel;

  // Basic identifiers
  String get id => apiModel.id;

  // Localized fields
  String get name => apiModel.name.getLocalizedName();
}

// -------------------------- My Challenge Progress Summary Model-----------------------------

@freezed
abstract class MyChallengeProgressSummaryModel
    with _$MyChallengeProgressSummaryModel {
  const factory MyChallengeProgressSummaryModel({
    required UserChallengeSummary apiModel,
  }) = _MyChallengeProgressSummaryModel;

  factory MyChallengeProgressSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$MyChallengeProgressSummaryModelFromJson(json);

  /// Factory to create from API model
  factory MyChallengeProgressSummaryModel.fromApiModel(
    UserChallengeSummary apiModel,
  ) {
    return MyChallengeProgressSummaryModel(
      apiModel: apiModel,
    );
  }
}

/// Convenience accessors for UI and filtering
extension MyChallengeProgressSummaryModelExtension
    on MyChallengeProgressSummaryModel {
  // Underlying API model
  UserChallengeSummary get api => apiModel;

  // Team info
  ChallengeTeamPublicView get team => ChallengeTeamPublicView.fromJson(
        apiModel.team as Map<String, dynamic>,
      );
  String get teamId => team.id;

  // Total steps
  int get totalSteps => apiModel.totalSteps;

  // Rank
  int get rank => apiModel.rank as int? ?? 0;

  // Status
  bool get isRewardClaimed => apiModel.claimedDate != null;

  int get rollAmount => apiModel.remainingRolls as int? ?? 0;
}
