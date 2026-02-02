import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/widgets/widgets.dart';
import 'package:avatar_demo/models/filter_type.dart';
import 'package:avatar_demo/utils/filter_utils.dart';
import 'package:avatar_demo/getx/avatar_controller.dart';

class AvatarPageGetX extends StatelessWidget {
  const AvatarPageGetX({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AvatarController());

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: Column(
        children: [
          _buildTitle(context),
          _buildFilterBar(context, controller),
          Expanded(
            child: Obx(() {
              if (controller.avatars.isEmpty) {
                return EmptyState(
                  onClearFilters: () => controller.clearFilters(),
                );
              }
              return _buildAvatarGrid(controller.avatars);
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildTitle(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: AppSpacing.titlePadding,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(l10n.allAvatars, style: AppTypography.pageTitle),
      ),
    );
  }

  Widget _buildFilterBar(BuildContext context, AvatarController controller) {
    return Obx(() {
      final filters = controller.filterState.value;
        return Container(
        padding: AppSpacing.filterBarPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                          if (filters.hasActiveFilters)
                            Padding(
                              padding: const EdgeInsets.only(right: AppSpacing.md),
                              child: ClearFilterButton(
                                onTap: () => controller.clearFilters(),
                              ),
                            ),
                        _buildFilterChipButton(context, controller, FilterType.gender, filters.selectedGenders),
                        const SizedBox(width: AppSpacing.md),
                        _buildFilterChipButton(context, controller, FilterType.age, filters.selectedAgeRanges),
                        const SizedBox(width: AppSpacing.md),
                        _buildFilterChipButton(context, controller, FilterType.pose, filters.selectedPoses),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    });
  }

  Widget _buildFilterChipButton(BuildContext context, AvatarController controller, FilterType type, Set<dynamic> selectedValues) {
    final l10n = AppLocalizations.of(context)!;
    return FilterChipButton(
      label: l10n.filterTypeLabel(type),
      count: selectedValues.isNotEmpty
          ? selectedValues.length
          : null,
      isActive: selectedValues.isNotEmpty,
      onTap: () => _showFilter(controller, type),
    );
  }

  Widget _buildAvatarGrid(List<Avatar> avatars) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount =
            AppSpacing.getGridCrossAxisCount(constraints.maxWidth);
        return GridView.builder(
          padding: AppSpacing.screenPadding,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: AppSpacing.gridSpacing,
            mainAxisSpacing: AppSpacing.gridSpacing,
            childAspectRatio: AppSpacing.gridAspectRatio,
          ),
          itemCount: avatars.length,
          itemBuilder: (context, index) {
            return AvatarCard(avatar: avatars[index]);
          },
        );
      },
    );
  }

  void _showFilter(AvatarController controller, FilterType type) {
    final currentFilters = controller.filterState.value;

    final Set<String> selectedValues = switch (type) {
      FilterType.gender => currentFilters.selectedGenders
          .map((g) => g == Gender.male ? 'male' : 'female')
          .toSet(),
      FilterType.age => currentFilters.selectedAgeRanges.map((a) => a.name).toSet(),
      FilterType.pose => currentFilters.selectedPoses.map((p) => p.name).toSet(),
    };

    showModalBottomSheet(
      context: Get.context!,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.overlayStart,
      builder: (context) {
        final l10n = AppLocalizations.of(context)!;
        return FilterModal(
          title: l10n.filterTypeLabel(type),
          filterType: type,
          options: l10n.getFilterOptions(type),
          selectedValues: selectedValues,
          onSave: (selected) {
            switch (type) {
              case FilterType.gender:
                final genders = selected
                    .map(FilterUtils.genderFromString)
                    .whereType<Gender>()
                    .toSet();
                controller.applyFilters(
                  controller.filterState.value.copyWith(selectedGenders: genders),
                );
                return;
              case FilterType.age:
                final ageRanges = selected
                    .map(FilterUtils.ageRangeFromString)
                    .whereType<AgeRange>()
                    .toSet();
                controller.applyFilters(
                  controller.filterState.value
                      .copyWith(selectedAgeRanges: ageRanges),
                );
                return;
              case FilterType.pose:
                final poses = selected
                    .map(FilterUtils.poseFromString)
                    .whereType<Pose>()
                    .toSet();
                controller.applyFilters(
                  controller.filterState.value.copyWith(selectedPoses: poses),
                );
                return;
            }
          },
        );
      },
    );
  }
}
