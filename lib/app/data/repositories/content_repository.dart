import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

// Repository to handle content-related data fetching (Introductions, Terms and Conditions)
class ContentRepository {
  ContentRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch all active banners
  Future<Result<TermAndConditionPublicView?>> getTermsAndCondition() async {
    final response = await _api.apiV1TermAndConditionsGet();
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No terms and conditions found (404) - returning null',
        );
        return const Result.ok(null);
      }
      return Result.error(Exception('Failed to fetch terms and conditions'));
    }
  }

  Future<Result<List<Introduction>>> getIntroductions() async {
    final response = await _api.apiV1IntroductionsGet();
    if (response.isSuccessful && response.body != null) {
      return Result.ok(response.body!);
    } else {
      if (response.statusCode == 404) {
        logger.t(
          'No introductions found (404) - returning empty list',
        );
        return const Result.ok(<Introduction>[]);
      }
      return Result.error(Exception('Failed to fetch introductions'));
    }
  }

  /// Fetch privacy policy HTML content
  Future<Result<String>> getPrivacyPolicy() async {
    final response = await _api.privacyPolicyGet();
    if (response.isSuccessful) {
      return Result.ok(response.bodyString);
    } else {
      return Result.error(Exception('Failed to fetch privacy policy'));
    }
  }
}
