import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/campaign_models.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/data/models/qr_location_model.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

part 'highlight_models.freezed.dart';
part 'highlight_models.g.dart';

@freezed
abstract class HighlightModel with _$HighlightModel {
  const factory HighlightModel({
    required HighlightPublicView apiModel,
  }) = _HighlightModel;

  factory HighlightModel.fromJson(Map<String, dynamic> json) =>
      _$HighlightModelFromJson(json);

  factory HighlightModel.fromApiModel(
    HighlightPublicView apiModel,
  ) {
    return HighlightModel(apiModel: apiModel);
  }
}

/// Extension to provide convenient access to HighlightPublicView properties
extension HighlightModelExtension on HighlightModel {
  /// Get the underlying HighlightPublicView API model
  HighlightPublicView get api => apiModel;

  /// Convenience getters to access HighlightPublicView properties directly
  String get id => apiModel.id;
  String get name => apiModel.name.getLocalizedName();

  CampaignModel? get campaign {
    final campaignJson = apiModel.campaign as Map<String, dynamic>?;
    if (campaignJson == null) {
      return null;
    }
    return CampaignModel.fromApiModel(
      CampaignPublicViewWithMeta.fromJson(campaignJson),
    );
  }

  String? get campaignAddress => campaign?.location.address;
}
