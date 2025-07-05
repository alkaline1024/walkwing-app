import 'package:dio/dio.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/utils/logger.dart';

// for debug catch exception
// ignore: unused_element
void _logError(DioException e) {
  if (e.response != null) {
    logger.e(e.response?.data);
  } else {
    logger.e(e.message);
  }
}

class ApiClient {
  ApiClient({Dio? httpClient})
      : _httpClient = httpClient ??
            Dio(BaseOptions(baseUrl: AppInformation.apiURI)); // new DIO no auth

  final Dio _httpClient;
}
