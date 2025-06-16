import 'package:dio/dio.dart';
import 'package:walkwing/app/data/models/login_request_model.dart';
import 'package:walkwing/app/data/models/login_response_model.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

// for debug catch exception
// ignore: unused_element
void _logError(DioException e) {
  if (e.response != null) {
    logger.e(e.response?.data);
  } else {
    logger.e(e.message);
  }
}

class AuthApiClient {
  AuthApiClient({required Dio httpClient}) : _httpClient = httpClient;

  final Dio _httpClient;

  Future<Result<LoginResponseModel>> login(
    LoginRequestModel loginRequest,
  ) async {
    try {
      final response = await _httpClient.post<Map<String, dynamic>>(
        '/auth/sign-in',
        data: loginRequest.toJson(), // Send model as JSON
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        return Result.ok(LoginResponseModel.fromJson(response.data!));
      } else {
        return Result.error(
          DioException(
            message: 'Login error',
            requestOptions: response.requestOptions,
          ),
        );
      }
    } on DioException catch (e) {
      return Result.error(e);
    }
  }
}
