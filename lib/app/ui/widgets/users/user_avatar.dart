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
    final colorScheme = Theme.of(context).colorScheme;

    // Use theme colors
    final bgColor = colorScheme.surfaceContainerHighest;
    final borderColor = colorScheme.primary;

    return Obx(() {
      // Add version parameter only if current user and image version > 0
      final currentUser = userRepository.user;
      final shouldBustCache =
          currentUser?.id == userId && userRepository.imageVersion > 0;
      final finalUrl = shouldBustCache
          ? '$avatarUrl?v=${userRepository.imageVersion}'
          : avatarUrl;

      // Get username from current user for fallback display
      final displayName = currentUser?.id == userId 
          ? currentUser?.username?.toString() 
          : null;

      Widget avatar = Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: bgColor,
          border: Border.all(color: borderColor, width: 2),
        ),
        child: ClipOval(
          child: Image.network(
            finalUrl,
            width: size,
            height: size,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              // Show initial letter or default avatar icon when image fails
              return _DefaultAvatar(
                size: size,
                name: displayName,
              );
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
  const _DefaultAvatar({
    required this.size,
    this.name,
  });

  final double size;
  final String? name;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final initial = name?.isNotEmpty == true ? name![0].toUpperCase() : null;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorScheme.surfaceContainerHighest,
      ),
      child: initial != null
          ? Center(
              child: Text(
                initial,
                style: TextStyle(
                  fontSize: size * 0.45,
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
            )
          : Icon(
              LucideIcons.circleUser,
              size: size * 0.8,
              color: colorScheme.onSurfaceVariant,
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
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: colorScheme.surfaceContainerHighest,
      ),
      child: Center(
        child: SizedBox(
          width: size * 0.4,
          height: size * 0.4,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              colorScheme.primary,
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
