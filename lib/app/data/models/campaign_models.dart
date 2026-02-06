import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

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
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();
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
  LocationModel get location => LocationModel.fromApiModel(apiModel.location);

  num? get startingPrice => apiModel.startingPrice as num?;

  DateTime get campaignStartedDate => apiModel.campaignStartedDate.toLocal();
  DateTime get campaignEndedDate => apiModel.campaignEndedDate.toLocal();

  DateTime get registrationStartedDate =>
      apiModel.registrationStartedDate.toLocal();
  DateTime get registrationEndedDate =>
      apiModel.registrationEndedDate.toLocal();

  int get maximumParticipants => apiModel.maximumParticipants ?? 0;
  int get participantsCount => (apiModel.participantsCount as int) ?? 0;

  CampaignPublicViewWithMetaCompleteCondition get completeCondition =>
      apiModel.completeCondition;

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
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();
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

  QrLocationModel? get qrLocation {
    if (apiModel.qrLocation == null) {
      return null;
    }
    return QrLocationModel.fromApiModel(
      QrLocation.fromJson(apiModel.qrLocation as Map<String, dynamic>),
    );
  }

  String? get locationAddress => qrLocation?.location.address;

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
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();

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

// ! ==================== User Campaign Progress Model ====================

@freezed
abstract class UserCampaignProgressModel with _$UserCampaignProgressModel {
  const factory UserCampaignProgressModel({
    required UserCampaignProgressPublicView apiModel,
  }) = _UserCampaignProgressModel;

  factory UserCampaignProgressModel.fromJson(Map<String, dynamic> json) =>
      _$UserCampaignProgressModelFromJson(json);

  factory UserCampaignProgressModel.fromApiModel(
    UserCampaignProgressPublicView apiModel,
  ) {
    return UserCampaignProgressModel(apiModel: apiModel);
  }
}
