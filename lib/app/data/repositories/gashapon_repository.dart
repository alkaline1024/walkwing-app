import 'package:walkwing/app/data/models/backpack_models.dart';
import 'package:walkwing/app/data/models/gashapon_model.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class GashaponRepository {
  GashaponRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch all gashapon machines
  Future<Result<List<GashaponMachineModel>>> getGashaponMachines() async {
    try {
      logger.t('Fetching gashapon machines...');
      final response = await _api.apiV1GashaponMachinesGet();

      if (response.isSuccessful && response.body != null) {
        final gashaponMachines =
            response.body!.map(GashaponMachineModel.fromApiModel).toList();
        logger.d('Fetched ${gashaponMachines.length} gashapon machines');
        return Result.ok(gashaponMachines);
      } else {
        // Handle 404 errors gracefully - no gashapon machines found
        if (response.statusCode == 404) {
          logger.t('No gashapon machines found (404) - returning empty list');
          return const Result.ok(<GashaponMachineModel>[]);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching gashapon machines', error: e);
      return Result.error(
        AppException('Failed to fetch gashapon machines: $e'),
      );
    }
  }

  /// Fetch gashapon rewards for a specific gashapon machine
  Future<Result<List<GashaponRewardModel>>>
      getGashaponRewardsByGashaponMachineId(String gashaponMachineId) async {
    try {
      logger.t(
        'Fetching gashapon rewards for gashapon machine: $gashaponMachineId ',
      );
      final response =
          await _api.apiV1GashaponMachinesGashaponMachineIdRewardsGet(
        gashaponMachineId: gashaponMachineId,
      );

      if (response.isSuccessful && response.body != null) {
        final rewards = response.body!.map((reward) {
          return GashaponRewardModel.fromApiModel(reward);
        }).toList();
        logger.d(
          'Fetched ${rewards.length} gashapon rewards for gashapon machine $gashaponMachineId',
        );
        return Result.ok(rewards);
      } else {
        // Handle 404 errors gracefully - no gashapon rewards found
        if (response.statusCode == 404) {
          logger.t(
              'No gashapon rewards found for machine $gashaponMachineId (404) - returning empty list');
          return const Result.ok(<GashaponRewardModel>[]);
        }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e(
        'Error fetching gashapon rewards for gashapon machine $gashaponMachineId',
        error: e,
      );
      return Result.error(AppException('Failed to fetch gashapon rewards: $e'));
    }
  }

  /// Roll the gashapon machine
  Future<Result<BackpackGashaponRewardModel>> rollGashaponMachine({
    required String gashaponMachineId,
  }) async {
    try {
      logger.t('Rolling gashapon machine: $gashaponMachineId');
      final response =
          await _api.apiV1GashaponMachinesGashaponMachineIdPurchasePost(
        gashaponMachineId: gashaponMachineId,
      );

      if (response.isSuccessful && response.body != null) {
        logger.d('Successfully rolled gashapon machine: $gashaponMachineId');
        final rolledReward = BackpackGashaponRewardModel.fromApiModel(
          response.body!,
        );
        return Result.ok(rolledReward);
      } else {
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error rolling gashapon machine: $gashaponMachineId', error: e);
      return Result.error(AppException('Failed to roll gashapon machine: $e'));
    }
  }
}
