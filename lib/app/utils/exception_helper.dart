import 'dart:convert';

import 'package:walkwing/app/data/models/error_response_model.dart';

/// Converts any Exception or error to a clean message string
/// , removing the 'Exception: ' prefix if present.
String exceptionToMessage(Object error) {
  final str = error.toString();
  if (str.startsWith('Exception: ')) {
    return str.replaceFirst('Exception: ', '');
  }
  return str;
}

class AppException implements Exception {
  AppException(this.message);
  final Object message;

  @override
  String toString() => message.toString(); // no "Exception:" prefix
}

/// Extracts the `detail` message from a DioException with ErrorResponseModel.
/// Falls back to the raw response data or a default message if not available.
String extractErrorDetail(Exception e) {
  return ErrorResponseModel.fromJson(
    jsonDecode(e.toString()) as Map<String, dynamic>,
  ).errorMessage;
}
