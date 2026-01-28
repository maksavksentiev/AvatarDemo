import 'package:get/get.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/core/di/service_locator.dart';
import 'package:avatar_demo/utils/logger.dart';

class AvatarController extends GetxController {
  final IAvatarRepository _repository;
  final AppLogger _logger;

  final RxList<Avatar> avatars = <Avatar>[].obs;
  final Rx<FilterState> filterState = const FilterState().obs;
  final RxString errorMessage = ''.obs;
  final RxBool isLoading = false.obs;

  AvatarController({
    IAvatarRepository? repository,
    AppLogger? logger,
  })  : _repository = repository ?? getIt<IAvatarRepository>(),
        _logger = logger ?? getIt<AppLogger>();

  @override
  void onInit() {
    super.onInit();
    loadAvatars();
  }

  void loadAvatars() {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      _logger.info('Loading avatars');
      
      final loadedAvatars = _repository.getAllAvatars();
      avatars.value = loadedAvatars;
      
      _logger.info('Loaded ${loadedAvatars.length} avatars');
    } catch (e, stackTrace) {
      _logger.error('Failed to load avatars', e, stackTrace);
      errorMessage.value = 'Failed to load avatars: ${e.toString()}';
      avatars.clear();
    } finally {
      isLoading.value = false;
    }
  }

  void applyFilters(FilterState newFilterState) {
    try {
      _logger.debug('Applying filters: ${newFilterState.toString()}');
      filterState.value = newFilterState;
      _updateFilteredAvatars();
    } catch (e, stackTrace) {
      _logger.error('Failed to apply filters', e, stackTrace);
      errorMessage.value = 'Failed to apply filters: ${e.toString()}';
    }
  }

  void clearFilters() {
    try {
      _logger.debug('Clearing all filters');
      filterState.value = const FilterState();
      _updateFilteredAvatars();
    } catch (e, stackTrace) {
      _logger.error('Failed to clear filters', e, stackTrace);
      errorMessage.value = 'Failed to clear filters: ${e.toString()}';
    }
  }

  void _updateFilteredAvatars() {
    try {
      final filters = filterState.value;
      final filtered = _repository.filterAvatars(
        genders: filters.selectedGenders.isEmpty ? null : filters.selectedGenders,
        ageRanges: filters.selectedAgeRanges.isEmpty ? null : filters.selectedAgeRanges,
        poses: filters.selectedPoses.isEmpty ? null : filters.selectedPoses,
      );
      avatars.value = filtered;
      _logger.debug('Filtered avatars: ${filtered.length} results');
    } catch (e, stackTrace) {
      _logger.error('Failed to filter avatars', e, stackTrace);
      errorMessage.value = 'Failed to filter avatars: ${e.toString()}';
    }
  }
}
