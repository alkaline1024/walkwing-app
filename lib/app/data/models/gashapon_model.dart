import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

part 'gashapon_model.freezed.dart';
part 'gashapon_model.g.dart';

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
///    ```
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

@freezed
abstract class GashaponMachineModel with _$GashaponMachineModel {
  const factory GashaponMachineModel({
    required GashaponMachinePublicView apiModel,
    required String imageUrl,
  }) = _GashaponMachineModel;

  factory GashaponMachineModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponMachineModelFromJson(json);

  factory GashaponMachineModel.fromApiModel(
    GashaponMachinePublicView apiModel,
  ) {
    return GashaponMachineModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getGashaponMachineImageUrl(apiModel.id),
    );
  }
}

/// Extension to provide convenient access to GashaponMachinePublicView properties
extension GashaponMachineModelExtension on GashaponMachineModel {
  /// Get the underlying GashaponMachinePublicView API model
  GashaponMachinePublicView get api => apiModel;

  /// Convenience getters to access GashaponMachinePublicView properties directly
  String get id => apiModel.id;
  String get name => apiModel.name.getLocalizedName();
  String get description => apiModel.description.getLocalizedName();
  int get price => apiModel.point;
  double get carbonPrice => apiModel.carbonPoint;
  int get purchaseLimit => apiModel.purchaseLimit;
  DateTime get startedDate => apiModel.startedDate.toLocal();
  DateTime get endedDate => apiModel.endedDate.toLocal();
  dynamic get status => apiModel.status;
  DateTime get createdDate => apiModel.createdDate.toLocal();
  DateTime get updatedDate => apiModel.updatedDate.toLocal();

  /// Get status as string (convenience method)
  String get statusName => apiModel.status.value?.toString() ?? '';

  /// Returns true if the gashapon machine is ongoing (current date is between startedDate and endedDate)
  bool get isOngoing {
    final now = DateTime.now();
    return now.isAfter(startedDate) && now.isBefore(endedDate);
  }

  /// Returns true if the gashapon machine is ended (current date is after endedDate)
  bool get isEnded {
    final now = DateTime.now();
    return now.isAfter(endedDate);
  }

  /// Returns a user-friendly status string: 'Ongoing' or 'Ended'
  String get displayStatus => isEnded ? 'Ended' : 'Ongoing';
}

@freezed
abstract class GashaponRewardModel with _$GashaponRewardModel {
  const factory GashaponRewardModel({
    required GashaponRewardWithChancePercentagePublicView apiModel,
    required String imageUrl,
  }) = _GashaponRewardModel;

  factory GashaponRewardModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponRewardModelFromJson(json);

  factory GashaponRewardModel.fromApiModel(
    GashaponRewardWithChancePercentagePublicView apiModel,
  ) {
    return GashaponRewardModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getGashaponItemImageUrl(apiModel.gashaponItem.id),
    );
  }
}

/// Extension to provide convenient access to GashaponRewardPublicView properties
extension GashaponRewardModelExtension on GashaponRewardModel {
  /// Get the underlying GashaponRewardPublicView API model
  GashaponRewardWithChancePercentagePublicView get api => apiModel;

  String get id => api.id;

  /// Get the gashapon item name and chance percentage for UI
  String get gashaponItemName => api.gashaponItem.name.getLocalizedName();
  double get chancePercentage => api.chancePercentage;
}

@freezed
abstract class GashaponRolledRewardItemModel
    with _$GashaponRolledRewardItemModel {
  const factory GashaponRolledRewardItemModel({
    required UserGashaponRewardPublicView apiModel,
    required String imageUrl,
  }) = _GashaponRolledRewardItemModel;

  factory GashaponRolledRewardItemModel.fromJson(Map<String, dynamic> json) =>
      _$GashaponRolledRewardItemModelFromJson(json);

  factory GashaponRolledRewardItemModel.fromApiModel(
    UserGashaponRewardPublicView apiModel,
  ) {
    return GashaponRolledRewardItemModel(
      apiModel: apiModel,
      imageUrl: ApiUrlHelper.getGashaponItemImageUrl(
        apiModel.gashaponReward.gashaponItem.id,
      ),
    );
  }
}

/// Extension to provide convenient access to UserGashaponRewardPublicView properties
extension GashaponRolledRewardItemModelExtension
    on GashaponRolledRewardItemModel {
  /// Get the underlying UserGashaponRewardPublicView API model
  UserGashaponRewardPublicView get api => apiModel;

  String get id => api.id;

  /// Get the gashapon item name for UI
  String get gashaponItemName => api.gashaponReward.gashaponItem.name.getLocalizedName();
}
