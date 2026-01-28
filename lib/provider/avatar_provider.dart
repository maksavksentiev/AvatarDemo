import 'package:flutter/foundation.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/core/di/service_locator.dart';
import 'package:avatar_demo/utils/logger.dart';

class AvatarProvider with ChangeNotifier {
  final IAvatarRepository _repository;
  final AppLogger _logger;

  List<Avatar> _avatars = [];
  FilterState _filterState = const FilterState();
  String _errorMessage = '';
  bool _isLoading = false;

  List<Avatar> get avatars => _avatars;
  FilterState get filterState => _filterState;
  String get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;

  AvatarProvider({
    IAvatarRepository? repository,
    AppLogger? logger,
  })  : _repository = repository ?? getIt<IAvatarRepository>(),
        _logger = logger ?? getIt<AppLogger>() {
    loadAvatars();
  }

  void loadAvatars() {
    try {
      _isLoading = true;
      _errorMessage = '';
      notifyListeners();
      
      _logger.info('Loading avatars');
      _avatars = _repository.getAllAvatars();
      _logger.info('Loaded ${_avatars.length} avatars');
    } catch (e, stackTrace) {
      _logger.error('Failed to load avatars', e, stackTrace);
      _errorMessage = 'Failed to load avatars: ${e.toString()}';
      _avatars = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void applyFilters(FilterState newFilterState) {
    try {
      _logger.debug('Applying filters: ${newFilterState.toString()}');
      _filterState = newFilterState;
      _updateFilteredAvatars();
    } catch (e, stackTrace) {
      _logger.error('Failed to apply filters', e, stackTrace);
      _errorMessage = 'Failed to apply filters: ${e.toString()}';
      notifyListeners();
    }
  }

  void clearFilters() {
    try {
      _logger.debug('Clearing all filters');
      _filterState = const FilterState();
      _updateFilteredAvatars();
    } catch (e, stackTrace) {
      _logger.error('Failed to clear filters', e, stackTrace);
      _errorMessage = 'Failed to clear filters: ${e.toString()}';
      notifyListeners();
    }
  }

  void _updateFilteredAvatars() {
    try {
      _avatars = _repository.filterAvatars(
        genders: _filterState.selectedGenders.isEmpty ? null : _filterState.selectedGenders,
        ageRanges: _filterState.selectedAgeRanges.isEmpty ? null : _filterState.selectedAgeRanges,
        poses: _filterState.selectedPoses.isEmpty ? null : _filterState.selectedPoses,
      );
      _logger.debug('Filtered avatars: ${_avatars.length} results');
    } catch (e, stackTrace) {
      _logger.error('Failed to filter avatars', e, stackTrace);
      _errorMessage = 'Failed to filter avatars: ${e.toString()}';
      _avatars = [];
    } finally {
      notifyListeners();
    }
  }
}
