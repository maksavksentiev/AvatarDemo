import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:avatar_demo/getx/avatar_controller.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/utils/logger.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'avatar_controller_test.mocks.dart';

@GenerateMocks([IAvatarRepository, AppLogger])
void main() {
  late AvatarController controller;
  late MockIAvatarRepository mockRepository;
  late MockAppLogger mockLogger;

  setUp(() {
    Get.testMode = true;
    mockRepository = MockIAvatarRepository();
    mockLogger = MockAppLogger();
  });

  tearDown(() {
    Get.reset();
  });

  group('AvatarController', () {
    test('initializes and loads avatars on init', () {
      final testAvatars = [
        const Avatar(
          id: '1',
          name: 'Test',
          imageUrl: 'test.jpg',
          gender: Gender.male,
          ageRange: AgeRange.adults,
          pose: Pose.standing,
        ),
      ];

      when(mockRepository.getAllAvatars()).thenReturn(testAvatars);

      controller = Get.put(AvatarController(
        repository: mockRepository,
        logger: mockLogger,
      ));

      // onInit is called synchronously when controller is put
      expect(controller.avatars.length, 1);
      expect(controller.avatars.first.name, 'Test');
      verify(mockRepository.getAllAvatars()).called(1);
      verify(mockLogger.info(any)).called(2); // "Loading avatars" and "Loaded X avatars"
    });

    test('loadAvatars updates avatars list', () {
      final testAvatars = [
        const Avatar(
          id: '1',
          name: 'Test1',
          imageUrl: 'test1.jpg',
          gender: Gender.male,
          ageRange: AgeRange.adults,
          pose: Pose.standing,
        ),
        const Avatar(
          id: '2',
          name: 'Test2',
          imageUrl: 'test2.jpg',
          gender: Gender.female,
          ageRange: AgeRange.youngAdults,
          pose: Pose.sitting,
        ),
      ];

      when(mockRepository.getAllAvatars()).thenReturn(testAvatars);

      controller = AvatarController(
        repository: mockRepository,
        logger: mockLogger,
      );

      controller.loadAvatars();

      expect(controller.avatars.length, 2);
      expect(controller.isLoading.value, false);
      verify(mockLogger.info(any)).called(2);
    });

    test('loadAvatars handles errors correctly', () {
      when(mockRepository.getAllAvatars()).thenThrow(Exception('Test error'));

      controller = AvatarController(
        repository: mockRepository,
        logger: mockLogger,
      );

      controller.loadAvatars();

      expect(controller.errorMessage.value, contains('Failed to load avatars'));
      expect(controller.avatars.isEmpty, true);
      expect(controller.isLoading.value, false);
      verify(mockLogger.error(any, any, any)).called(1);
    });

    test('applyFilters updates filter state and filters avatars', () {
      final allAvatars = [
        const Avatar(
          id: '1',
          name: 'Test1',
          imageUrl: 'test1.jpg',
          gender: Gender.male,
          ageRange: AgeRange.adults,
          pose: Pose.standing,
        ),
        const Avatar(
          id: '2',
          name: 'Test2',
          imageUrl: 'test2.jpg',
          gender: Gender.female,
          ageRange: AgeRange.youngAdults,
          pose: Pose.sitting,
        ),
      ];

      final filteredAvatars = [allAvatars[0]];

      when(mockRepository.getAllAvatars()).thenReturn(allAvatars);
      when(mockRepository.filterAvatars(
        genders: {Gender.male},
        ageRanges: null,
        poses: null,
      )).thenReturn(filteredAvatars);

      controller = AvatarController(
        repository: mockRepository,
        logger: mockLogger,
      );

      final filterState = FilterState(
        selectedGenders: {Gender.male},
      );

      controller.applyFilters(filterState);

      expect(controller.filterState.value.selectedGenders, {Gender.male});
      expect(controller.avatars.length, 1);
      verify(mockLogger.debug(any)).called(2);
    });

    test('clearFilters resets filter state', () {
      final testAvatars = [
        const Avatar(
          id: '1',
          name: 'Test',
          imageUrl: 'test.jpg',
          gender: Gender.male,
          ageRange: AgeRange.adults,
          pose: Pose.standing,
        ),
      ];

      when(mockRepository.getAllAvatars()).thenReturn(testAvatars);
      when(mockRepository.filterAvatars(
        genders: null,
        ageRanges: null,
        poses: null,
      )).thenReturn(testAvatars);

      controller = AvatarController(
        repository: mockRepository,
        logger: mockLogger,
      );

      controller.applyFilters(
        FilterState(selectedGenders: {Gender.male}),
      );
      controller.clearFilters();

      expect(controller.filterState.value.hasActiveFilters, false);
      verify(mockLogger.debug(any)).called(3);
    });
  });
}
