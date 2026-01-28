import 'package:equatable/equatable.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';

abstract class AvatarState extends Equatable {
  const AvatarState();

  @override
  List<Object?> get props => [];
}

class AvatarInitial extends AvatarState {
  const AvatarInitial();
}

class AvatarLoading extends AvatarState {
  const AvatarLoading();
}

class AvatarLoaded extends AvatarState {
  final List<Avatar> avatars;
  final FilterState filterState;

  const AvatarLoaded({
    required this.avatars,
    required this.filterState,
  });

  @override
  List<Object?> get props => [avatars, filterState];
}

class AvatarError extends AvatarState {
  final String message;

  const AvatarError(this.message);

  @override
  List<Object?> get props => [message];
}
