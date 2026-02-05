import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/core/theme/design_system.dart';
import 'package:avatar_demo/l10n/app_localizations.dart';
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
            _buildTitle(context),
            _buildFilterBar(context),
            Expanded(
              child: BlocBuilder<AvatarBloc, AvatarState>(
                builder: (context, state) {
                  if (state is AvatarLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is AvatarError) {
                    final l10n = AppLocalizations.of(context)!;
                    return Center(
                      child: Text(
                        '${l10n.errorPrefix}${state.message}',
                        style: AppTypography.bodyLarge.copyWith(color: AppColors.textTertiary),
                      ),
                    );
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

  Widget _buildFilterBar(BuildContext context) {
    return BlocBuilder<AvatarBloc, AvatarState>(
      builder: (context, state) {
        if (state is! AvatarLoaded) {
          return const SizedBox.shrink();
        }

        final filters = state.filterState;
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
                                onTap: () => context
                                    .read<AvatarBloc>()
                                    .add(const ClearFilters()),
                              ),
                            ),
                          _buildFilterChipButton(context, FilterType.gender, filters.selectedGenders),
                          const SizedBox(width: AppSpacing.md),
                          _buildFilterChipButton(context, FilterType.age, filters.selectedAgeRanges),
                          const SizedBox(width: AppSpacing.md),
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
    final l10n = AppLocalizations.of(context)!;
    return FilterChipButton(
      label: l10n.filterTypeLabel(type),
      count: selectedValues.isNotEmpty
          ? selectedValues.length
          : null,
      isActive: selectedValues.isNotEmpty,
      onTap: () => _showFilter(context, type),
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
