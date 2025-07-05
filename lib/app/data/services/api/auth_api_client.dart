import 'package:dio/dio.dart';
import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/data/models/login_request_model.dart';
import 'package:walkwing/app/data/models/login_response_model.dart';
import 'package:walkwing/app/data/models/refresh_token/refresh_token_request_model.dart';
import 'package:walkwing/app/data/models/refresh_token/refresh_token_response_model.dart';
import 'package:walkwing/app/data/models/register_request_model.dart';
import 'package:walkwing/app/data/models/user_response_model.dart';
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
  AuthApiClient({Dio? httpClient})
      : _httpClient = httpClient ??
            Dio(BaseOptions(baseUrl: AppInformation.apiURI)); // new DIO no auth

  final Dio _httpClient;

  Future<Result<LoginResponseModel>> login(
    LoginRequestModel loginRequest,
  ) async {
    try {
      final response = await _httpClient.post<Map<String, dynamic>>(
        '/auth/sign-in',
        data: loginRequest.toJson(), // Send model as JSON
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

  Future<Result<UserResponseModel>> register(
    RegisterRequestModel request,
  ) async {
    try {
      final response = await _httpClient.post<Map<String, dynamic>>(
        '/auth/sign-up',
        data: request.toJson(), // Send model as JSON
      );

      if (response.statusCode == 200) {
        return Result.ok(UserResponseModel.fromJson(response.data!));
      } else {
        return Result.error(
          DioException(
            message: 'Register error',
            requestOptions: response.requestOptions,
          ),
        );
      }
    } on DioException catch (e) {
      return Result.error(e);
    }
  }

  Future<Result<RefreshTokenResponseModel>> refreshToken(
    RefreshTokenRequestModel request,
  ) async {
    try {
      final tokenRefreshDio = Dio(BaseOptions(baseUrl: AppInformation.apiURI));
      final response = await tokenRefreshDio.post<Map<String, dynamic>>(
        '/auth/refresh-token',
        data: request.toJson(), // Send model as JSON
      );
      tokenRefreshDio.close();
      if (response.statusCode == 200) {
        return Result.ok(RefreshTokenResponseModel.fromJson(response.data!));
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
