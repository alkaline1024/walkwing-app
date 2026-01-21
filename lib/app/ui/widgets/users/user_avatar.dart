import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:walkwing/app/data/repositories/user_repository.dart';
import 'package:walkwing/app/utils/api_url_helper.dart';

/// A reusable widget for displaying user avatar images with error handling
class UserAvatar extends StatelessWidget {
  const UserAvatar({
    required this.userId,
    this.size = 48,
    this.onTap,
    super.key,
  });

  /// The user ID to fetch the avatar for
  final String userId;

  /// The size of the avatar (width and height)
  final double size;

  /// Optional callback when the avatar is tapped
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final userRepository = Get.find<UserRepository>();
    final avatarUrl = ApiUrlHelper.getUserProfileImageUrl(userId);

    return Obx(() {
      // Add version parameter only if current user and image version > 0
      final currentUser = userRepository.user;
      final shouldBustCache =
          currentUser?.id == userId && userRepository.imageVersion > 0;
      final finalUrl = shouldBustCache
          ? '$avatarUrl?v=${userRepository.imageVersion}'
          : avatarUrl;

      Widget avatar = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).colorScheme.surface,
        ),
        child: ClipOval(
          child: Image.network(
            finalUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Show default avatar icon when image fails to load
              return _DefaultAvatar(size: size);
            },
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) {
                return child;
              }
              // Show loading indicator while image is loading
              return _LoadingAvatar(size: size);
            },
          ),
        ),
      );

      if (onTap != null) {
        avatar = GestureDetector(
          onTap: onTap,
          child: avatar,
        );
      }

      return avatar;
    });
  }
}

/// Default avatar shown when no image is available or image fails to load
class _DefaultAvatar extends StatelessWidget {
  const _DefaultAvatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Icon(
        LucideIcons.circleUser,
        size: size * 0.8,
        color: Colors.grey[600],
      ),
    );
  }
}

/// Loading indicator shown while image is loading
class _LoadingAvatar extends StatelessWidget {
  const _LoadingAvatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Theme.of(context).colorScheme.surface,
      ),
      child: Center(
        child: SizedBox(
          width: size * 0.4,
          height: size * 0.4,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

/// A larger version of UserAvatar with additional features for profile pages
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    required this.userId,
    this.size = 72,
    this.onTap,
    this.showEditIndicator = false,
    super.key,
  });

  final String userId;
  final double size;
  final VoidCallback? onTap;
  final bool showEditIndicator;

  @override
  Widget build(BuildContext context) {
    final avatar = UserAvatar(
      userId: userId,
      size: size,
      onTap: onTap,
    );

    if (!showEditIndicator) {
      return avatar;
    }

    return Stack(
      children: [
        avatar,
        if (showEditIndicator)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.25,
              height: size * 0.25,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).colorScheme.surface,
                  width: 2,
                ),
              ),
              child: Icon(
                LucideIcons.pencil,
                size: size * 0.15,
                color: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
      ],
    );
  }
}
