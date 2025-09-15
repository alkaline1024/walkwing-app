import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'challenges_models.freezed.dart';
part 'challenges_models.g.dart';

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
  String get description => apiModel.description.getLocalizedName();

  // Slug
  String get slug => apiModel.slug;

  // Additional reward info
  // Map<String, dynamic>? get additionalRewardInfo =>
  //     apiModel.additionalRewardInfo;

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

  /// Status
  bool get isOngoing {
    final now = DateTime.now();
    return now.isAfter(challengeStartedDate) &&
        now.isBefore(challengeEndedDate);
  }

  bool get isEnded {
    final now = DateTime.now();
    return now.isAfter(challengeEndedDate);
  }

  String get displayStatus => isEnded ? 'Ended' : 'Ongoing';
}
