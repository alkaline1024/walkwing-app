import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class BannerRepository {
  BannerRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;

  /// Fetch all active banners
  Future<Result<List<Banner>>> getBanners() async {
    try {
      logger.t('Fetching banners...');
      final response = await _api.apiV1BannersGet();

      if (response.isSuccessful && response.body != null) {
        final banners = response.body!;
        logger.d('Fetched ${banners.length} banners');

        // Filter active banners (if needed, based on status and dates)
        final activeBanners = banners.where((banner) {
          final now = DateTime.now();
          return banner.startedDate.isBefore(now) &&
              banner.endedDate.isAfter(now);
        }).toList();

        logger.d('${activeBanners.length} active banners found');
        return Result.ok(activeBanners);
      } else {
        // // Handle 404 errors gracefully - no banners found
        // if (response.statusCode == 404) {
        //   logger.t('No banners found (404) - returning empty list');
        //   return const Result.ok(<Banner>[]);
        // }

        logger.e('API error: ${response.error}');
        return Result.error(AppException(response.error!));
      }
    } catch (e) {
      logger.e('Error fetching banners', error: e);
      return Result.error(Exception('Failed to fetch banners: $e'));
    }
  }
}
