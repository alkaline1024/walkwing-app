import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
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
      return Result.error(Exception('Failed to fetch terms and conditions'));
    }
  }
}
