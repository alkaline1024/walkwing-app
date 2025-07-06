import 'package:chopper/chopper.dart';
import 'package:walkwing/app/data/models/login_request_model.dart';
import 'package:walkwing/app/data/models/login_response_model.dart';
import 'package:walkwing/app/data/models/refresh_token/refresh_token_request_model.dart';
import 'package:walkwing/app/data/models/refresh_token/refresh_token_response_model.dart';
import 'package:walkwing/app/data/models/register_request_model.dart';
import 'package:walkwing/app/data/models/user_response_model.dart';
import 'package:walkwing/app/data/services/api/walkwing_api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';

/// AuthApiClient using Chopper/Walkwingapi
class AuthApiClient {
  final Walkwingapi _api = WalkwingApiClient().api;

  Future<Result<LoginResponseModel>> login(
    LoginRequestModel loginRequest,
  ) async {
    try {
      final response = await _api.client.send(
        Request(
          'POST',
          Uri.parse('/auth/sign-in'),
          _api.client.baseUrl,
          body: loginRequest.toJson(),
        ),
      );
      if (response.isSuccessful && response.body != null) {
        return Result.ok(
          LoginResponseModel.fromJson(
            response.body! as Map<String, dynamic>,
          ),
        );
      } else {
        return Result.error(
          AppException(response.error.toString()),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<UserResponseModel>> register(
    RegisterRequestModel request,
  ) async {
    try {
      final response = await _api.client.send(
        Request(
          'POST',
          Uri.parse('/auth/sign-up'),
          _api.client.baseUrl,
          body: request.toJson(),
        ),
      );
      if (response.isSuccessful && response.body != null) {
        return Result.ok(
          UserResponseModel.fromJson(response.body! as Map<String, dynamic>),
        );
      } else {
        return Result.error(
          AppException('Register error: ${response.error ?? response.body}'),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<RefreshTokenResponseModel>> refreshToken(
    RefreshTokenRequestModel request,
  ) async {
    try {
      final response = await _api.client.send(
        Request(
          'POST',
          Uri.parse('/auth/refresh-token'),
          _api.client.baseUrl,
          body: request.toJson(),
        ),
      );
      if (response.isSuccessful && response.body != null) {
        return Result.ok(
          RefreshTokenResponseModel.fromJson(
            response.body! as Map<String, dynamic>,
          ),
        );
      } else {
        return Result.error(
          AppException(
            'Refresh token error: ${response.error ?? response.body}',
          ),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }
}
