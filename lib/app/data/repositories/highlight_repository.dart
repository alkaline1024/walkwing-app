import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class HighlightRepository {
  HighlightRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  Future<Result<List<HighlightPublicView>>> getHighlights() async {
    try {
      final response = await _api.apiV1HighlightsGet();
      if (response.isSuccessful && response.body != null) {
        return Result.ok(response.body!);
      } else {
        if (response.statusCode == 404) {
          logger.t(
            'No highlights (404) - returning empty list',
          );
          return const Result.ok([]);
        }
        return Result.error(Exception('Failed to fetch highlights'));
      }
    } catch (e, stackTrace) {
      logger.e('Exception in getHighlights', error: e, stackTrace: stackTrace);
      return Result.error(Exception('Failed to fetch highlights: $e'));
    }
  }
}
