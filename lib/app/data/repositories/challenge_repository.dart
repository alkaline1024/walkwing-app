import 'package:walkwing/app/data/models/challenge_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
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

  /// Fetch challenge leaderboard by challenge ID
  Future<Result<List<ChallengeLeaderboardModel>>> getChallengeLeaderboard(
    String challengeId,
  ) async {
    try {
      logger.t('Fetching challenge leaderboard for challengeId: $challengeId');
      final response = await _api.apiV1ChallengesChallengeIdLeaderboardGet(
        challengeId: challengeId,
      );

      if (response.isSuccessful && response.body != null) {
        final leaderboard =
            response.body!.map(ChallengeLeaderboardModel.fromApiModel).toList();
        logger
          ..d('Fetched challenge leaderboard for challengeId: $challengeId')
          ..d('Fetched ${leaderboard.length} leaderboard entries');
        return Result.ok(leaderboard);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching challenge leaderboard', error: e);
      return Result.error(
        AppException('Failed to fetch challenge leaderboard: $e'),
      );
    }
  }

  /// Fetch challenge gashapon machine by challenge ID
  Future<Result<GashaponMachineModel?>> getChallengeGashaponMachine(
    String challengeId,
  ) async {
    try {
      logger.t(
        'Fetching challenge gashapon machine for challengeId: $challengeId',
      );
      final response = await _api.apiV1ChallengesChallengeIdGashaponMachinesGet(
        challengeId: challengeId,
      );

      if (response.isSuccessful && response.body != null) {
        final gashaponMachines =
            response.body!.map(GashaponMachineModel.fromApiModel).toList();
        logger.d(
          'Fetched challenge gashapon machine for challengeId: $challengeId',
        );
        if (gashaponMachines.isEmpty) {
          return const Result.ok(null);
        }
        return Result.ok(gashaponMachines[0]);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching challenge gashapon machine', error: e);
      return Result.error(
        AppException('Failed to fetch challenge gashapon machine: $e'),
      );
    }
  }

  /// Fetch challenge by ID
  Future<Result<ChallengeWithJoinedTeamModel?>> getChallengeById(
    String id,
  ) async {
    try {
      logger.t('Fetching challenge by id: $id');
      final response = await _api.apiV1ChallengesChallengeIdGet(
        challengeId: id,
      );

      if (response.isSuccessful && response.body != null) {
        final challenge =
            ChallengeWithJoinedTeamModel.fromApiModel(response.body!);
        logger.d('Fetched challenge by id: $id');
        return Result.ok(challenge);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching challenge by id', error: e);
      return Result.error(AppException('Failed to fetch challenge: $e'));
    }
  }

  /// Fetch challenge teams by challenge ID
  Future<Result<List<ChallengeTeamModel>>> getChallengeTeams(
    String challengeId,
  ) async {
    try {
      logger.t('Fetching challenge teams for challengeId: $challengeId');
      final response = await _api.apiV1ChallengesChallengeIdChallengeTeamsGet(
        challengeId: challengeId,
      );

      if (response.isSuccessful && response.body != null) {
        final teams =
            response.body!.map(ChallengeTeamModel.fromApiModel).toList();
        logger.d(
          'Fetched ${teams.length} challenge teams for challengeId: $challengeId',
        );
        return Result.ok(teams);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching challenge teams', error: e);
      return Result.error(AppException('Failed to fetch challenge teams: $e'));
    }
  }

  /// Join a challenge team
  Future<Result<void>> joinChallengeTeam({
    required String challengeId,
    required String teamId,
  }) async {
    try {
      logger.t(
        'Joining challenge team for challengeId: $challengeId, teamId: $teamId',
      );
      final response = await _api
          .apiV1ChallengesChallengeIdChallengeTeamsChallengeTeamIdJoinPost(
        challengeId: challengeId,
        challengeTeamId: teamId,
      );

      if (response.isSuccessful) {
        logger.d(
          'Joined challenge team for challengeId: $challengeId, teamId: $teamId',
        );
        return const Result.ok(null);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error joining challenge team', error: e);
      return Result.error(AppException('Failed to join challenge team: $e'));
    }
  }

  /// Fetch user's challenge progress by challenge ID
  Future<Result<MyChallengeProgressSummaryModel>> getUserChallengeProgress(
    String challengeId,
  ) async {
    try {
      logger.t(
        'Fetching user challenge progress for challengeId: $challengeId',
      );
      final response =
          await _api.apiV1ChallengesChallengeIdMyProgressSummaryGet(
        challengeId: challengeId,
      );

      if (response.isSuccessful && response.body != null) {
        final progress =
            MyChallengeProgressSummaryModel.fromApiModel(response.body!);
        logger.d(
          'Fetched user challenge progress for challengeId: $challengeId',
        );
        return Result.ok(progress);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching user challenge progress', error: e);
      return Result.error(
        AppException('Failed to fetch user challenge progress: $e'),
      );
    }
  }

  /// Update user's challenge progress by challenge ID
  Future<Result<void>> updateUserChallengeProgress(
    String challengeId,
  ) async {
    try {
      logger.t(
        'Updating user challenge progress for challengeId: $challengeId',
      );
      final response =
          await _api.apiV1ChallengesChallengeIdUserChallengeProgressPost(
        challengeId: challengeId,
      );

      if (response.isSuccessful) {
        logger.d(
          'Updated user challenge progress for challengeId: $challengeId',
        );
        return const Result.ok(null);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error updating user challenge progress', error: e);
      return Result.error(
        AppException('Failed to update user challenge progress: $e'),
      );
    }
  }

  /// claim challenge reward by challenge ID
  Future<Result<ChallengeClaimRewardResponseModel>> claimChallengeReward(
    String challengeId,
  ) async {
    try {
      logger.t('Claiming challenge reward for challengeId: $challengeId');
      final response = await _api.apiV1ChallengesChallengeIdClaimRewardPost(
        challengeId: challengeId,
      );

      if (response.isSuccessful && response.body != null) {
        final claimRewardResponse =
            ChallengeClaimRewardResponseModel.fromApiModel(response.body!);
        logger.d('Claimed challenge reward for challengeId: $challengeId');
        return Result.ok(claimRewardResponse);
      } else {
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error claiming challenge reward', error: e);
      return Result.error(
        AppException('Failed to claim challenge reward: $e'),
      );
    }
  }
}
