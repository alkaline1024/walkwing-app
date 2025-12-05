import 'package:chopper/chopper.dart';
import 'package:get/get.dart';
import 'package:walkwing/app/data/services/api/api_client.dart';
import 'package:walkwing/app/swagger_generated_code/walkwingapi.swagger.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';
import 'package:walkwing/app/utils/exception_helper.dart';
import 'package:walkwing/app/utils/logger.dart';
import 'package:walkwing/app/utils/result.dart';

class UserRepository {
  UserRepository({
    required ApiClient apiClient,
  }) : _api = apiClient.api;

  final Walkwingapi _api;
  UserProfile? _user;
  final RxInt _imageVersion = 0.obs;

  UserProfile? get user => _user;
  int get imageVersion => _imageVersion.value;

  /// Fetch the current user's information
  Future<Result<void>> fetchUser() async {
    final response = await _api.apiV1AuthMeGet();
    if (response.isSuccessful) {
      _user = response.body;
      return const Result.ok(null);
    } else {
      logger.e(AppException(response.error!));
      return Result.error(AppException(response.error!));
    }
  }

  /// Update user information
  Future<Result<UpdateUserInfo>> updateUser(UpdateUserInfo updateInfo) async {
    try {
      final response = await _api.apiV1UsersPut(body: updateInfo);
      if (response.isSuccessful) {
        logger.i('User information updated successfully');
        // Refresh user data after update
        await fetchUser();
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to update user information: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error updating user information: $error');
      return Result.error(error);
    }
  }

  /// Change user password
  Future<Result<User>> changePassword({
    required String currentPassword,
    required String newPassword,
    required String confirmNewPassword,
  }) async {
    try {
      final changePasswordRequest = ChangeUserPassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
        confirmNewPassword: confirmNewPassword,
      );

      final response = await _api.apiV1UsersChangePasswordPost(
        body: changePasswordRequest,
      );

      if (response.isSuccessful) {
        await fetchUser();
        logger.i('Password changed successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to change password: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error changing password: $error');
      return Result.error(error);
    }
  }

  /// Upload profile image
  Future<Result<User>> uploadProfileImage(String filePath) async {
    try {
      // generated code wrong so build custom one
      final request = Request(
        'POST',
        Uri.parse('/api/v1/users/profile-image'),
        _api.client.baseUrl,
        parts: [
          PartValueFile(
            'profile_image',
            filePath,
          ),
        ],
        multipart: true,
      );
      final response = await _api.client.send<User, User>(request);

      if (response.isSuccessful && response.body != null) {
        await fetchUser();
        _imageVersion.value++; // Increment version to bust cache
        logger.i('Profile image uploaded successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to upload profile image: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error uploading profile image: $error');
      return Result.error(error);
    }
  }

  /// Delete profile image
  Future<Result<User>> deleteProfileImage() async {
    try {
      final response = await _api.apiV1UsersProfileImageDelete();

      if (response.isSuccessful) {
        await fetchUser();
        _imageVersion.value++; // Increment version to bust cache
        logger.i('Profile image deleted successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to delete profile image: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error deleting profile image: $error');
      return Result.error(error);
    }
  }

  /// Get profile image URL for a specific user
  String? getProfileImageUrl(String userId) {
    return ApiUrlHelper.getUserProfileImageUrl(userId);
  }

  /// Get available profile tags
  Future<Result<List<TagPublicView>>> getProfileTags() async {
    try {
      final response = await _api.apiV1TagsProfileGet();
      if (response.isSuccessful) {
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to get profile tags: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error getting profile tags: $error');
      return Result.error(error);
    }
  }

  /// Update user display tag
  Future<Result<User>> updateDisplayTag(String tagId) async {
    try {
      final updateRequest = UpdateUserDisplayTag(tagId: tagId);
      final response =
          await _api.apiV1UsersDisplayTagPatch(body: updateRequest);

      if (response.isSuccessful) {
        await fetchUser(); // Refresh user data
        logger.i('Display tag updated successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to update display tag: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error updating display tag: $error');
      return Result.error(error);
    }
  }

  /// Get user's available gashapon rewards (badges)
  Future<Result<List<UserGashaponRewardPublicView>>> getUserAvailableBadges({
    int? page,
    int? size,
  }) async {
    try {
      final response = await _api.apiV1UserGashaponRewardsGet(
        page: page,
        size: size,
      );
      logger.i('getUserAvailableBadges: ${response.body}');
      if (response.isSuccessful) {
        final badges = response.body?.items ?? [];
        return Result.ok(badges);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to get user available badges: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error getting user available badges: $error');
      return Result.error(error);
    }
  }

  /// Update user display badges
  Future<Result<User>> updateDisplayBadges(List<String> badgeIds) async {
    try {
      final updateRequest = UpdateUserDisplayBadges(badgeIds: badgeIds);
      final response =
          await _api.apiV1UsersDisplayBadgesPatch(body: updateRequest);

      if (response.isSuccessful) {
        await fetchUser(); // Refresh user data
        logger.i('Display badges updated successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to update display badges: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error updating display badges: $error');
      return Result.error(error);
    }
  }

  bool isUserAddressFilled() {
    if (user != null && user!.address is Map<String, dynamic>) {
      final addr = Address.fromJson(user!.address as Map<String, dynamic>);
      final address1 = addr.address1;
      final city = addr.city;
      final state = addr.state;
      final zipCode = addr.zipCode;
      final country = addr.country;

      return (address1 != null && address1.toString().isNotEmpty == true) &&
          (city != null && city.toString().isNotEmpty == true) &&
          (state != null && state.toString().isNotEmpty == true) &&
          (zipCode != null && zipCode.toString().isNotEmpty == true) &&
          (country.isNotEmpty == true);
    }
    return false;
  }

  /// Delete user account
  Future<Result<UserPublicViewWithId>> deleteAccount(String password) async {
    try {
      final deleteRequest = DeleteAccount(password: password);
      final response = await _api.apiV1AuthMeDelete(body: deleteRequest);

      if (response.isSuccessful) {
        logger.i('Account deleted successfully');
        return Result.ok(response.body!);
      } else {
        final error = AppException(response.error!);
        logger.e('Failed to delete account: $error');
        return Result.error(error);
      }
    } catch (e) {
      final error = AppException(e.toString());
      logger.e('Error deleting account: $error');
      return Result.error(error);
    }
  }

  String getUserName() {
    if (user != null) {
      return user!.username as String;
    }
    return 'You';
  }

  /// Reset user state (useful for logout)
  void reset() {
    _user = null;
    _imageVersion.value = 0;
  }
}
