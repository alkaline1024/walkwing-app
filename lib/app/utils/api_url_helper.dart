import 'package:walkwing/app/config/app_information.dart';

/// Utility class to construct API URLs using the same patterns as the chopper API
class ApiUrlHelper {
  /// Constructs the introduction image URL using the same pattern as the chopper API
  /// The chopper API uses: '/api/v1/introductions/${introductionId}/introduction-image'
  static String getIntroductionImageUrl(String introductionId) {
    return '${AppInformation.apiURI}/api/v1/introductions/$introductionId/image-file';
  }

  /// Constructs the introduction video URL using the same pattern as the chopper API
  /// The chopper API uses: '/api/v1/introductions/${introductionId}/introduction-video'
  static String getIntroductionVideoUrl(String introductionId) {
    return '${AppInformation.apiURI}/api/v1/introductions/$introductionId/video-file';
  }

  /// Constructs the shop item image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/shop-items/${shopItemId}/item-image'
  /// This method constructs the full URL with the base URI
  static String getShopItemImageUrl(String shopItemId) {
    return '${AppInformation.apiURI}/api/v1/shop-items/$shopItemId/item-image';
  }

  /// Constructs the shop image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/shops/${shopId}/shop-image'
  static String getShopImageUrl(String shopId) {
    return '${AppInformation.apiURI}/api/v1/shops/$shopId/shop-image';
  }

  /// Constructs the shop catalog URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/shops/${shopId}/shop-catalog'
  static String getShopCatalogUrl(String shopId) {
    return '${AppInformation.apiURI}/api/v1/shops/$shopId/shop-item-catalog';
  }

  /// Constructs the user profile image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/users/${userId}/profile-image'
  static String getUserProfileImageUrl(String userId) {
    return '${AppInformation.apiURI}/api/v1/users/$userId/profile-image';
  }

  /// Constructs the banner image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/banners/${bannerId}/banner-image'
  static String getBannerImageUrl(String bannerId) {
    return '${AppInformation.apiURI}/api/v1/banners/$bannerId/banner-image';
  }

  /// Constructs the campaign image URL using the same pattern as the chopper API
  /// 
  /// The chopper API uses: '/api/v1/campaigns/${campaignId}/campaign-image'
  static String getCampaignImageUrl(String campaignId) {
    return '${AppInformation.apiURI}/api/v1/campaigns/$campaignId/campaign-image';
  }

  /// Constructs the challenge image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/challenges/${challengeId}/challenge-image'
  static String getChallengeImageUrl(String challengeId) {
    return '${AppInformation.apiURI}/api/v1/challenges/$challengeId/challenge-image';
  }

  /// Constructs the gashapon machine image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/gashapon-machines/${gashaponMachineId}/gashapon-machine-image'
  static String getGashaponMachineImageUrl(String gashaponMachineId) {
    return '${AppInformation.apiURI}/api/v1/gashapon-machines/$gashaponMachineId/gashapon-machine-image';
  }

  /// Constructs the gashapon item image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/gashapon-items/${gashaponItemId}/gashapon-item-image'
  static String getGashaponItemImageUrl(String gashaponItemId) {
    return '${AppInformation.apiURI}/api/v1/gashapon-items/$gashaponItemId/gashapon-item-image';
  }

  /// Constructs the highlight image URL using the same pattern as the chopper API
  ///
  /// The chopper API uses: '/api/v1/highlights/${highlightId}/highlight-image'
  static String getHighlightImageUrl(String highlightId) {
    return '${AppInformation.apiURI}/api/v1/highlights/$highlightId/highlight-image';
  }

  /// Generic method to construct any API URL with path parameters
  ///
  /// Example usage:
  /// ```dart
  /// final url = ApiUrlHelper.buildUrl('/api/v1/shop-items/{id}/item-image', {'id': '123'});
  /// // Result: 'http://localhost:8080/api/v1/shop-items/123/item-image'
  /// ```
  static String buildUrl(String pathTemplate, Map<String, String> pathParams) {
    var url = '${AppInformation.apiURI}$pathTemplate';

    for (final entry in pathParams.entries) {
      url = url.replaceAll('{${entry.key}}', entry.value);
    }

    return url;
  }
}
