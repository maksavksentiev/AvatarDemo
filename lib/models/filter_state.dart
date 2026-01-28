import 'package:equatable/equatable.dart';
import 'package:avatar_demo/models/avatar.dart';

class FilterState extends Equatable {
  final Set<Gender> selectedGenders;
  final Set<AgeRange> selectedAgeRanges;
  final Set<Pose> selectedPoses;

  const FilterState({
    this.selectedGenders = const {},
    this.selectedAgeRanges = const {},
    this.selectedPoses = const {},
  });

  bool get hasActiveFilters =>
      selectedGenders.isNotEmpty ||
      selectedAgeRanges.isNotEmpty ||
      selectedPoses.isNotEmpty;

  FilterState copyWith({
    Set<Gender>? selectedGenders,
    Set<AgeRange>? selectedAgeRanges,
    Set<Pose>? selectedPoses,
  }) {
    return FilterState(
      selectedGenders: selectedGenders ?? this.selectedGenders,
      selectedAgeRanges: selectedAgeRanges ?? this.selectedAgeRanges,
      selectedPoses: selectedPoses ?? this.selectedPoses,
    );
  }

  FilterState clear() {
    return const FilterState();
  }

  @override
  List<Object?> get props => [selectedGenders, selectedAgeRanges, selectedPoses];
}
