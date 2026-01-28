import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/core/di/service_locator.dart';
import 'package:avatar_demo/utils/logger.dart';
import 'package:avatar_demo/bloc/avatar_event.dart';
import 'package:avatar_demo/bloc/avatar_state.dart';

class AvatarBloc extends Bloc<AvatarEvent, AvatarState> {
  final IAvatarRepository _repository;
  final AppLogger _logger;

  AvatarBloc({
    IAvatarRepository? repository,
    AppLogger? logger,
  })  : _repository = repository ?? getIt<IAvatarRepository>(),
        _logger = logger ?? getIt<AppLogger>(),
        super(const AvatarInitial()) {
    on<LoadAvatars>(_onLoadAvatars);
    on<ApplyFilters>(_onApplyFilters);
    on<ClearFilters>(_onClearFilters);
    on<UpdateGenderFilter>(_onUpdateGenderFilter);
    on<UpdateAgeFilter>(_onUpdateAgeFilter);
    on<UpdatePoseFilter>(_onUpdatePoseFilter);
  }

  void _onLoadAvatars(LoadAvatars event, Emitter<AvatarState> emit) async {
    try {
      emit(const AvatarLoading());
      _logger.info('Loading avatars');
      
      final avatars = _repository.getAllAvatars();
      _logger.info('Loaded ${avatars.length} avatars');
      
      emit(AvatarLoaded(
        avatars: avatars,
        filterState: const FilterState(),
      ));
    } catch (e, stackTrace) {
      _logger.error('Failed to load avatars', e, stackTrace);
      emit(AvatarError('Failed to load avatars: ${e.toString()}'));
    }
  }

  void _onApplyFilters(ApplyFilters event, Emitter<AvatarState> emit) {
    if (state is AvatarLoaded) {
      try {
        _logger.debug('Applying filters: ${event.filterState.toString()}');
        final filteredAvatars = _repository.filterAvatars(
          genders: event.filterState.selectedGenders.isEmpty
              ? null
              : event.filterState.selectedGenders,
          ageRanges: event.filterState.selectedAgeRanges.isEmpty
              ? null
              : event.filterState.selectedAgeRanges,
          poses: event.filterState.selectedPoses.isEmpty
              ? null
              : event.filterState.selectedPoses,
        );
        _logger.debug('Filtered avatars: ${filteredAvatars.length} results');
        emit(AvatarLoaded(
          avatars: filteredAvatars,
          filterState: event.filterState,
        ));
      } catch (e, stackTrace) {
        _logger.error('Failed to apply filters', e, stackTrace);
        emit(AvatarError('Failed to apply filters: ${e.toString()}'));
      }
    }
  }

  void _onClearFilters(ClearFilters event, Emitter<AvatarState> emit) {
    if (state is AvatarLoaded) {
      try {
        _logger.debug('Clearing all filters');
        final allAvatars = _repository.getAllAvatars();
        emit(AvatarLoaded(
          avatars: allAvatars,
          filterState: const FilterState(),
        ));
      } catch (e, stackTrace) {
        _logger.error('Failed to clear filters', e, stackTrace);
        emit(AvatarError('Failed to clear filters: ${e.toString()}'));
      }
    }
  }

  void _onUpdateGenderFilter(
    UpdateGenderFilter event,
    Emitter<AvatarState> emit,
  ) {
    if (state is AvatarLoaded) {
      final currentState = state as AvatarLoaded;
      final newFilterState = currentState.filterState.copyWith(
        selectedGenders: event.genders,
      );
      add(ApplyFilters(newFilterState));
    }
  }

  void _onUpdateAgeFilter(UpdateAgeFilter event, Emitter<AvatarState> emit) {
    if (state is AvatarLoaded) {
      final currentState = state as AvatarLoaded;
      final newFilterState = currentState.filterState.copyWith(
        selectedAgeRanges: event.ageRanges,
      );
      add(ApplyFilters(newFilterState));
    }
  }

  void _onUpdatePoseFilter(UpdatePoseFilter event, Emitter<AvatarState> emit) {
    if (state is AvatarLoaded) {
      final currentState = state as AvatarLoaded;
      final newFilterState = currentState.filterState.copyWith(
        selectedPoses: event.poses,
      );
      add(ApplyFilters(newFilterState));
    }
  }
}
