import 'package:dio/dio.dart';
import 'package:walkwing/app/data/models/error_response_model.dart';

/// Extracts the `detail` message from a DioException with ErrorResponseModel.
/// Falls back to the raw response data or a default message if not available.
String extractErrorDetail(DioException error) {
  final data = error.response?.data;
  if (data is Map<String, dynamic> && data['detail'] != null) {
    try {
      final model = ErrorResponseModel.fromJson(data);
      return model.detail;
    } catch (_) {
      return data['detail'].toString();
    }
  }
  return data?.toString() ?? 'Unknown error';
}
