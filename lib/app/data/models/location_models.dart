import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

part 'location_models.freezed.dart';
part 'location_models.g.dart';

@freezed
abstract class LocationModel with _$LocationModel {
  const factory LocationModel({
    required Location apiModel,
  }) = _LocationModel;

  factory LocationModel.fromJson(Map<String, dynamic> json) =>
      _$LocationModelFromJson(json);

  factory LocationModel.fromApiModel(Location apiModel) {
    return LocationModel(apiModel: apiModel);
  }
}

/// Extension to provide convenient access to Location properties
extension LocationModelExtension on LocationModel {
  /// Get the underlying Location API model
  Location get api => apiModel;

  /// Convenience getters to access Location properties directly
  String? get address => (apiModel.address as Object?)?.getLocalizedName();
  List<String> get provinces => apiModel.provinces as List<String>? ?? [];
  num? get latitude => apiModel.latitude as num?;
  num? get longitude => apiModel.longitude as num?;
  num? get radiusInMeters => apiModel.radius as num?;
}
