import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.enums.swagger.dart'
    as enums;
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class HighlightRepository {
  HighlightRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  Future<Result<List<HighlightPublicView>>> getHighlights({
    enums.ApiV1HighlightsGetHighlightType? highlightType,
  }) async {
    try {
      final response = await _api.apiV1HighlightsGet(
        highlightType: highlightType,
      );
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

  Future<Result<List<HighlightPublicView>>> getCampaignHighlights() async {
    return getHighlights(
      highlightType: enums.ApiV1HighlightsGetHighlightType.campaign,
    );
  }

  Future<Result<List<HighlightPublicView>>> getChallengeHighlights() async {
    return getHighlights(
      highlightType: enums.ApiV1HighlightsGetHighlightType.challenge,
    );
  }
}
