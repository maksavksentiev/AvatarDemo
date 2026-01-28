import 'package:equatable/equatable.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/models/avatar.dart';

abstract class AvatarEvent extends Equatable {
  const AvatarEvent();

  @override
  List<Object?> get props => [];
}

class LoadAvatars extends AvatarEvent {
  const LoadAvatars();
}

class ApplyFilters extends AvatarEvent {
  final FilterState filterState;

  const ApplyFilters(this.filterState);

  @override
  List<Object?> get props => [filterState];
}

class ClearFilters extends AvatarEvent {
  const ClearFilters();
}

class UpdateGenderFilter extends AvatarEvent {
  final Set<Gender> genders;

  const UpdateGenderFilter(this.genders);

  @override
  List<Object?> get props => [genders];
}

class UpdateAgeFilter extends AvatarEvent {
  final Set<AgeRange> ageRanges;

  const UpdateAgeFilter(this.ageRanges);

  @override
  List<Object?> get props => [ageRanges];
}

class UpdatePoseFilter extends AvatarEvent {
  final Set<Pose> poses;

  const UpdatePoseFilter(this.poses);

  @override
  List<Object?> get props => [poses];
}
