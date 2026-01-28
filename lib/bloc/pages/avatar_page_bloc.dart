import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/widgets/avatar_card.dart';
import 'package:avatar_demo/widgets/empty_state.dart';
import 'package:avatar_demo/widgets/filter_chip.dart';
import 'package:avatar_demo/widgets/filter_modal.dart';
import 'package:avatar_demo/models/filter_type.dart';
import 'package:avatar_demo/utils/filter_utils.dart';
import 'package:avatar_demo/bloc/avatar_bloc.dart';
import 'package:avatar_demo/bloc/avatar_event.dart';
import 'package:avatar_demo/bloc/avatar_state.dart';

class AvatarPageBloc extends StatelessWidget {
  const AvatarPageBloc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
          children: [
            _buildTitle(),
            _buildFilterBar(context),
            Expanded(
              child: BlocBuilder<AvatarBloc, AvatarState>(
                builder: (context, state) {
                  if (state is AvatarLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is AvatarError) {
                    return Center(child: Text('Error: ${state.message}'));
                  }
                  if (state is AvatarLoaded) {
                    if (state.avatars.isEmpty) {
                      return EmptyState(
                        onClearFilters: () => context.read<AvatarBloc>().add(const ClearFilters()),
                      );
                    }
                    return _buildAvatarGrid(state.avatars);
                  }
                  return const SizedBox.shrink();
                },
              ),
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

  Widget _buildFilterBar(BuildContext context) {
    return BlocBuilder<AvatarBloc, AvatarState>(
      builder: (context, state) {
        if (state is! AvatarLoaded) {
          return const SizedBox.shrink();
        }

        final filters = state.filterState;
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
                                onTap: () => context
                                    .read<AvatarBloc>()
                                    .add(const ClearFilters()),
                              ),
                            ),
                          _buildFilterChipButton(context, FilterType.gender, filters.selectedGenders),
                          const SizedBox(width: 8),
                          _buildFilterChipButton(context, FilterType.age, filters.selectedAgeRanges),
                          const SizedBox(width: 8),
                          _buildFilterChipButton(context, FilterType.pose, filters.selectedPoses),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterChipButton(BuildContext context, FilterType type, Set<dynamic> selectedValues) {
    return FilterChipButton(
      label: type.label,  
      count: selectedValues.isNotEmpty
          ? selectedValues.length
          : null,
      isActive: selectedValues.isNotEmpty,
      onTap: () => _showFilter(context, type),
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

  void _showFilter(BuildContext context, FilterType type) {
    final bloc = context.read<AvatarBloc>();
    final state = bloc.state;
    if (state is! AvatarLoaded) return;

    final currentFilters = state.filterState;

    final Set<String> selectedValues = switch (type) {
      FilterType.gender => currentFilters.selectedGenders
          .map((g) => g == Gender.male ? 'male' : 'female')
          .toSet(),
      FilterType.age => currentFilters.selectedAgeRanges.map((a) => a.name).toSet(),
      FilterType.pose => currentFilters.selectedPoses.map((p) => p.name).toSet(),
    };

    showModalBottomSheet(
      context: context,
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
                bloc.add(UpdateGenderFilter(genders));
                return;
              case FilterType.age:
                final ageRanges = selected
                    .map(FilterUtils.ageRangeFromString)
                    .whereType<AgeRange>()
                    .toSet();
                bloc.add(UpdateAgeFilter(ageRanges));
                return;
              case FilterType.pose:
                final poses = selected
                    .map(FilterUtils.poseFromString)
                    .whereType<Pose>()
                    .toSet();
                bloc.add(UpdatePoseFilter(poses));
                return;
            }
          },
        );
      },
    );
  }
}
