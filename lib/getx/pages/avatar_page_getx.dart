import 'package:flutter/material.dart';
import 'package:get/get.dart';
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
          _buildTitle(),
          _buildFilterBar(controller),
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

  Widget _buildTitle() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          'All avatars',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBar(AvatarController controller) {
    return Obx(() {
      final filters = controller.filterState.value;
      return Container(
        padding: const EdgeInsets.all(16),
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
                              padding: const EdgeInsets.only(right: 8),
                              child: ClearFilterButton(
                                onTap: () => controller.clearFilters(),
                              ),
                            ),
                        _buildFilterChipButton(controller, FilterType.gender, filters.selectedGenders),
                        const SizedBox(width: 8),
                        _buildFilterChipButton(controller, FilterType.age, filters.selectedAgeRanges),
                        const SizedBox(width: 8),
                        _buildFilterChipButton(controller, FilterType.pose, filters.selectedPoses),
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

  Widget _buildFilterChipButton(AvatarController controller, FilterType type, Set<dynamic> selectedValues) {
    return FilterChipButton(
      label: type.label,
      count: selectedValues.isNotEmpty
          ? selectedValues.length
          : null,
      isActive: selectedValues.isNotEmpty,
      onTap: () => _showFilter(controller, type),
    );
  }

  Widget _buildAvatarGrid(List<Avatar> avatars) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.737, // 112/152
      ),
      itemCount: avatars.length,
      itemBuilder: (context, index) {
        return AvatarCard(avatar: avatars[index]);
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
      backgroundColor: Colors.transparent,
      builder: (context) {
        return FilterModal(
          title: type.label,
          filterType: type,
          options: FilterUtils.getFilterOptions(type),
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
