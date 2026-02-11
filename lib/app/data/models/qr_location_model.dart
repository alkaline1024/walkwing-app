import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/models/location_models.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/extensions/localized_name_extension.dart';

part 'qr_location_model.freezed.dart';
part 'qr_location_model.g.dart';

@freezed
abstract class QrLocationModel with _$QrLocationModel {
  const factory QrLocationModel({
    required QrLocation apiModel,
  }) = _QrLocationModel;

  factory QrLocationModel.fromJson(Map<String, dynamic> json) =>
      _$QrLocationModelFromJson(json);

  factory QrLocationModel.fromApiModel(QrLocation apiModel) {
    return QrLocationModel(apiModel: apiModel);
  }
}

/// Extension to provide convenient access to Location properties
extension QrLocationModelExtension on QrLocationModel {
  /// Get the underlying Location API model
  QrLocation get api => apiModel;

  LocationModel get location => LocationModel.fromApiModel(apiModel.location);
}
