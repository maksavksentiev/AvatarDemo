import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';
import 'package:avatar_demo/models/avatar.dart';

class AvatarCard extends StatelessWidget {
  final Avatar avatar;
  final bool isSelected;

  const AvatarCard({
    super.key,
    required this.avatar,
    this.isSelected = false,
  });

  String _getGenderText(BuildContext context) {
    return AppLocalizations.of(context)!.genderLabel(avatar.gender);
  }

  int _getAgeNumber() {
    // Return a representative age for each range
    switch (avatar.ageRange) {
      case AgeRange.youngAdults:
        return 21;
      case AgeRange.adults:
        return 29;
      case AgeRange.middleAged:
        return 38;
      case AgeRange.olderAdults:
        return 65;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: AppRadius.card,
        border: Border.all(
          color: isSelected ? AppColors.selectedBorder : AppColors.border,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.card,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Avatar image with caching
            CachedNetworkImage(
              imageUrl: avatar.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) => Container(
                color: AppColors.loading,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
              errorWidget: (context, url, error) => Container(
                color: AppColors.placeholder,
                child: const Icon(Icons.person, size: 50),
              ),
            ),
            // Gradient overlay at bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: AppSpacing.avatarOverlayHeight,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.overlayStart,
                      AppColors.overlayMid,
                      AppColors.overlayEnd,
                    ],
                  ),
                ),
              ),
            ),
            // Text overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: AppSpacing.avatarOverlayPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      avatar.name,
                      style: AppTypography.cardTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.gapXs),
                    Text(
                      '${_getGenderText(context)} · ${_getAgeNumber()}',
                      style: AppTypography.cardSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
