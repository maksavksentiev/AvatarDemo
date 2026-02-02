import 'package:flutter/material.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';

class EmptyState extends StatelessWidget {
  final VoidCallback? onClearFilters;

  const EmptyState({
    super.key,
    this.onClearFilters,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'lib/resources/assets/empty_placeholder.png',
            width: AppSpacing.emptyIllustrationSize,
            height: AppSpacing.emptyIllustrationSize,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(
                Icons.search_off,
                size: AppSpacing.emptyIconSize,
                color: AppColors.error,
              );
            },
          ),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.nothingFoundWithFilters,
            textAlign: TextAlign.center,
            style: AppTypography.sectionTitle,
          ),
          if (onClearFilters != null) ...[
            const SizedBox(height: AppSpacing.gapXxl),
            ConstrainedBox(
              constraints: const BoxConstraints(
                minWidth: AppSpacing.emptyButtonMinWidth,
                minHeight: AppSpacing.emptyButtonMinHeight,
              ),
              child: ElevatedButton(
                onPressed: onClearFilters,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.surface,
                  foregroundColor: AppColors.textSecondary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xxxxl,
                    vertical: AppSpacing.xl,
                  ),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.secondaryButton,
                    side: const BorderSide(
                      color: AppColors.border,
                      width: 1,
                    ),
                  ),
                ),
                child: Text(l10n.clearFilters, style: AppTypography.buttonSecondary),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
