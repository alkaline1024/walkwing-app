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
        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching gashapon machines: $e');
      return Result.error(
        AppException('Failed to fetch gashapon machines: $e'),
      );
    }
  }
}
