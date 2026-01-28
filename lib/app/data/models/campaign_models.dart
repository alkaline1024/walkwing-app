import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'campaign_models.freezed.dart';
part 'campaign_models.g.dart';

/// Extension to handle localized names from API models
///
/// This extension works with the API models that return `name` and `description` as `Object` type.
/// The API is designed to handle localized content with language keys (en, th, zh, ms).
///
/// Usage examples:
///
/// 1. In UI widgets, use the extension method:
///    ```dart
///    Text(campaign.name.getLocalizedName())
///    ```
///
/// 2. For programmatic access with a specific locale:
///    ```dart
///    String name = campaign.name.getLocalizedNameByLocale('th');
///    ```
///
/// 3. The system automatically uses Get.deviceLocale to determine the user's language preference.
///
/// 4. API response example:
///    ```json
///    {
///      "name": {
///        "en": "Walkaround Trip",
///        "th": "ทริปเดินเล่น",
///        "zh": "漫步之旅",
///        "ms": "Perjalanan Jalan-Jalan"
///      }
///    }
///    ```

enum CampaignType {
  missionWalk,
  tripWalk,
  cityWalk,
}

enum CampaignMissionType {
  scanQrCode,
  question,
}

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

// ! =================== Campaign Model ====================

@freezed
abstract class CampaignModel with _$CampaignModel {
  const factory CampaignModel({
    required CampaignPublicViewWithMeta apiModel,
    required String imageUrl,
  }) = _CampaignModel;

  factory CampaignModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignModelFromJson(json);

  factory CampaignModel.fromApiModel(CampaignPublicViewWithMeta apiModel) {
    return CampaignModel(
      apiModel: apiModel,
      imageUrl: '', // API doesn't provide image URL, will need to be handled
    );
  }

  /// Factory method to create CampaignModel with a custom image URL
  factory CampaignModel.withImageUrl(
      CampaignPublicViewWithMeta apiModel, String imageUrl) {
    return CampaignModel(
      apiModel: apiModel,
      imageUrl: imageUrl,
    );
  }
}

/// Extension to provide convenient access to CampaignPublicViewWithMeta properties
extension CampaignModelExtension on CampaignModel {
  /// Get the underlying CampaignPublicViewWithMeta API model
  CampaignPublicViewWithMeta get api => apiModel;

  /// Convenience getters to access CampaignPublicViewWithMeta properties directly
  String get id => apiModel.id;
  Object get name => apiModel.name;
  Object get description => apiModel.description;
  CampaignType get campaignType {
    switch (apiModel.campaignType) {
      case CampaignPublicViewWithMetaCampaignType.missionWalk:
        return CampaignType.missionWalk;
      case CampaignPublicViewWithMetaCampaignType.tripWalk:
        return CampaignType.tripWalk;
      case CampaignPublicViewWithMetaCampaignType.cityWalk:
        return CampaignType.cityWalk;
      // ignore: no_default_cases
      default:
        return CampaignType.missionWalk;
    }
  }

  CampaignPublicViewWithMetaStatus get status => apiModel.status;
  Location get location => apiModel.location;

  num? get startingPrice => apiModel.startingPrice as num?;

  DateTime get campaignStartedDate => apiModel.campaignStartedDate.toLocal();
  DateTime get campaignEndedDate => apiModel.campaignEndedDate.toLocal();

  DateTime get registrationStartedDate =>
      apiModel.registrationStartedDate.toLocal();
  DateTime get registrationEndedDate =>
      apiModel.registrationEndedDate.toLocal();

  DateTime get createdDate => apiModel.createdDate.toLocal();
  DateTime get updatedDate => apiModel.updatedDate.toLocal();

  /// Get status as string (convenience method)
  String get statusName => apiModel.status.value?.toString() ?? '';
}

// ! =================== Campaign Mission Model ====================

@freezed
abstract class CampaignMissionModel with _$CampaignMissionModel {
  const factory CampaignMissionModel({
    required CampaignMissionPublicViewWithProgress apiModel,
  }) = _CampaignMissionModel;

  factory CampaignMissionModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignMissionModelFromJson(json);

  factory CampaignMissionModel.fromApiModel(
    CampaignMissionPublicViewWithProgress apiModel,
  ) {
    return CampaignMissionModel(apiModel: apiModel);
  }
}

/// Extension to provide convenient access to CampaignMissionPublicViewWithProgress properties
extension CampaignMissionModelExtension on CampaignMissionModel {
  /// Get the underlying CampaignMissionPublicViewWithProgress API model
  CampaignMissionPublicViewWithProgress get api => apiModel;

  /// Convenience getters to access CampaignMissionPublicViewWithProgress properties directly
  String get id => apiModel.id;
  Object get name => apiModel.name;
  Object get description => apiModel.description;
  bool get isRequired => apiModel.isRequired ?? false;
  bool get isCompleted => apiModel.isCompleted ?? false;

  CampaignMissionType get missionType {
    switch (apiModel.missionType) {
      case CampaignMissionPublicViewWithProgressMissionType.scanQrCode:
        return CampaignMissionType.scanQrCode;
      case CampaignMissionPublicViewWithProgressMissionType.question:
        return CampaignMissionType.question;
      // ignore: no_default_cases
      default:
        return CampaignMissionType.scanQrCode;
    }
  }

  CampaignMissionPublicViewWithProgressStatus get status => apiModel.status;

  DateTime get createdDate => apiModel.createdDate.toLocal();
  DateTime get updatedDate => apiModel.updatedDate.toLocal();

  /// Get status as string (convenience method)
  String get statusName => apiModel.status.value?.toString() ?? '';
}

// ! ==================== Campaign Ticket Model ====================

@freezed
abstract class CampaignTicketModel with _$CampaignTicketModel {
  const factory CampaignTicketModel({
    required CampaignTicketPublicView apiModel,
  }) = _CampaignTicketModel;

  factory CampaignTicketModel.fromJson(Map<String, dynamic> json) =>
      _$CampaignTicketModelFromJson(json);

  factory CampaignTicketModel.fromApiModel(
    CampaignTicketPublicView apiModel,
  ) {
    return CampaignTicketModel(apiModel: apiModel);
  }
}

/// Extension to provide convenient access to CampaignTicketPublicView properties
extension CampaignTicketModelExtension on CampaignTicketModel {
  /// Get the underlying CampaignTicketPublicView API model
  CampaignTicketPublicView get api => apiModel;

  /// Convenience getters to access CampaignTicketPublicView properties directly
  String get id => apiModel.id;
  Object get name => apiModel.name;
  Object get description => apiModel.description;

  int get salePrice => apiModel.salePrice;
  DateTime get saleStartedDate => apiModel.saleStartedDate.toLocal();
  DateTime get saleEndedDate => apiModel.saleEndedDate.toLocal();

  CampaignTicketPointDiscount? get pointDiscount => apiModel.pointDiscount;
  CampaignTicketCarbonPointDiscount? get carbonPointDiscount =>
      apiModel.carbonPointDiscount;
  bool get isDiscountAvailable =>
      (pointDiscount?.enabled != null && pointDiscount!.enabled!) ||
      (carbonPointDiscount?.enabled != null && carbonPointDiscount!.enabled!);

  CampaignTicketPublicViewStatus get status => apiModel.status;
}
