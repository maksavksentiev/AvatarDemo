import 'package:flutter/material.dart';
import 'package:avatar_demo/core/theme/design_system.dart';

class FilterChipButton extends StatelessWidget {
  final String label;
  final int? count;
  final VoidCallback onTap;
  final bool isActive;

  const FilterChipButton({
    super.key,
    required this.label,
    this.count,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.chip,
        child: Ink(
          padding: AppSpacing.chipPadding,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: AppRadius.chip,
            border: Border.all(
              color: AppColors.borderLight,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, style: AppTypography.chip),
              if (count != null && count! > 0) ...[
                const SizedBox(width: AppSpacing.gapSm),
                Container(
                  width: AppSpacing.filterBadgeSize,
                  height: AppSpacing.filterBadgeSize,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      count.toString(),
                      style: AppTypography.chipBadge,
                    ),
                  ),
                ),
              ],
              const SizedBox(width: AppSpacing.gapSm),
              const Icon(
                Icons.keyboard_arrow_down,
                size: AppSpacing.filterChipIconSize,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ClearFilterButton extends StatelessWidget {
  final VoidCallback onTap;

  const ClearFilterButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.clearButton,
        child: Ink(
          width: AppSpacing.filterChipSize,
          height: AppSpacing.filterChipSize,
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: AppRadius.clearButton,
            border: Border.all(
              color: AppColors.borderLight,
              width: 1,
            ),
          ),
          child: const Icon(
            Icons.close,
            size: AppSpacing.filterChipIconSize,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
