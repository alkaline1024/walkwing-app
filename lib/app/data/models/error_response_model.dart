// To parse this JSON data, do
//
//     final errorResponseModel = errorResponseModelFromJson(jsonString);

import 'dart:convert';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_response_model.freezed.dart';
part 'error_response_model.g.dart';

String errorResponseModelToJson(ErrorResponseModel data) =>
    json.encode(data.toJson());

@freezed
abstract class ErrorResponseModel with _$ErrorResponseModel {
  const factory ErrorResponseModel({
    /// Detail can be either a String or a List of validation errors
    @JsonKey(name: 'detail') required Object detail,
  }) = _ErrorResponseModel;

  factory ErrorResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseModelFromJson(json);
}

/// Extension to provide helper methods for error details
extension ErrorResponseModelExtension on ErrorResponseModel {
  /// Get the error message as a string
  String get errorMessage {
    if (detail is String) {
      return detail as String;
    } else if (detail is List) {
      final errors = detail as List;
      if (errors.isEmpty) return 'Unknown error';

      // Extract error messages from validation errors
      final messages = <String>[];
      for (final e in errors) {
        if (e is Map<String, dynamic>) {
          final msg = e['msg']?.toString() ?? '';
          final loc = e['loc'] is List ? (e['loc'] as List).join('.') : '';
          final message = loc.isNotEmpty ? '$loc: $msg' : msg;
          if (message.isNotEmpty) {
            messages.add(message);
          }
        } else {
          final message = e.toString();
          if (message.isNotEmpty) {
            messages.add(message);
          }
        }
      }

      return messages.isNotEmpty ? messages.join(', ') : 'Validation error';
    }
    return detail.toString();
  }

  /// Check if this is a validation error
  bool get isValidationError => detail is List;
}
