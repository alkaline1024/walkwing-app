import 'package:walkwing/app/data/models/challenges_models.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class ChallengeRepository {
  ChallengeRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch all challenges
  Future<Result<List<ChallengeModel>>> getChallenges() async {
    try {
      logger.t('Fetching challenges...');
      final response = await _api.apiV1ChallengesGet();

      if (response.statusCode == 200 && response.body != null) {
        final challenges =
            response.body!.map(ChallengeModel.fromApiModel).toList();
        logger.d('Fetched ${challenges.length} challenges');
        return Result.ok(challenges);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching challenges', error: e);
      return Result.error(AppException('Failed to fetch challenges: $e'));
    }
  }
}
