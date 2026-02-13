import 'package:walkwing/app/config/app_information.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/result.dart';

/// AuthApiClient using Chopper/Walkwingapi
class AuthApiClient {
  AuthApiClient({Walkwingapi? api})
      : _api = api ??
            Walkwingapi.create(
              baseUrl: Uri.parse(AppInformation.apiURI),
            );
  final Walkwingapi _api;

  Future<Result<SignInResponse>> login(
    SignIn request,
  ) async {
    try {
      final response = await _api.apiV1AuthSignInPost(body: request);
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<SignInResponse>> loginWithGoogle(
    GoogleMobileSignIn request,
  ) async {
    try {
      final response =
          await _api.apiV1AuthSignInGoogleMobilePost(body: request);
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<SignInResponse>> loginWithApple(
    AppleMobileSignIn request,
  ) async {
    try {
      final response = await _api.apiV1AuthSignInAppleMobilePost(body: request);
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<User>> register(
    SignUp request,
  ) async {
    try {
      final response = await _api.apiV1AuthSignUpPost(body: request);
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<void>> forgotPassword(String email) async {
    try {
      final response = await _api.apiV1AuthForgotPasswordPost(
          body: RequestForgotPasswordEmail(email: email));
      if (response.isSuccessful) {
        return const Result.ok(null);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }

  Future<Result<AccessTokenResponse>> refreshToken(
    RefreshToken request,
  ) async {
    try {
      final response = await _api.apiV1AuthRefreshTokenPost(body: request);
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        return Result.error(
          AppException(response.error!),
        );
      }
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }
}
