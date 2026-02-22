import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/result.dart';

class ActivityRepository {
  ActivityRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;
  Future<Result<List<Activity>>> getMyActivities({
    bool? isEnded,
  }) async {
    final res = await _api.apiV1ActivitiesGet(isEnded: isEnded);
    if (res.isSuccessful && res.body != null) {
      return Result.ok(res.body!);
    } else {
      return Result.error(
          Exception('Failed to fetch activities: ${res.error}'));
    }
  }

  Future<Result<int>> fetchActivityNotificationCount() async {
    try {
      final res = await _api.apiV1ActivitiesActiveCountGet();
      if (res.isSuccessful && res.body != null) {
        return Result.ok(res.body!);
      } else {
        return Result.error(
          Exception(
              'Failed to fetch activity notification count: ${res.error}'),
        );
      }
    } catch (e) {
      return Result.error(
          Exception('Error fetching activity notification count: $e'));
    }
  }
}
