import 'package:flutter_test/flutter_test.dart';
import 'package:avatar_demo/provider/avatar_provider.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/utils/logger.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'avatar_provider_test.mocks.dart';

@GenerateMocks([IAvatarRepository, AppLogger])
void main() {
  late AvatarProvider provider;
  late MockIAvatarRepository mockRepository;
  late MockAppLogger mockLogger;

  setUp(() {
    mockRepository = MockIAvatarRepository();
    mockLogger = MockAppLogger();
  });

  group('AvatarProvider', () {
    test('initializes and loads avatars', () {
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

      provider = AvatarProvider(
        repository: mockRepository,
        logger: mockLogger,
      );

      expect(provider.avatars.length, 1);
      expect(provider.avatars.first.name, 'Test');
      expect(provider.isLoading, false);
      verify(mockRepository.getAllAvatars()).called(1);
      verify(mockLogger.info(any)).called(2); // Called twice: "Loading avatars" and "Loaded X avatars"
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

      provider = AvatarProvider(
        repository: mockRepository,
        logger: mockLogger,
      );

      // Reset mocks to count only the second call
      clearInteractions(mockRepository);
      clearInteractions(mockLogger);

      provider.loadAvatars();

      expect(provider.avatars.length, 2);
      expect(provider.isLoading, false);
      verify(mockRepository.getAllAvatars()).called(1);
      verify(mockLogger.info(any)).called(2); // "Loading avatars" and "Loaded X avatars"
    });

    test('loadAvatars handles errors correctly', () {
      when(mockRepository.getAllAvatars()).thenThrow(Exception('Test error'));

      provider = AvatarProvider(
        repository: mockRepository,
        logger: mockLogger,
      );

      // Reset mocks to count only the second call
      clearInteractions(mockRepository);
      clearInteractions(mockLogger);
      
      when(mockRepository.getAllAvatars()).thenThrow(Exception('Test error'));

      provider.loadAvatars();

      expect(provider.errorMessage, contains('Failed to load avatars'));
      expect(provider.avatars.isEmpty, true);
      expect(provider.isLoading, false);
      verify(mockRepository.getAllAvatars()).called(1);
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

      provider = AvatarProvider(
        repository: mockRepository,
        logger: mockLogger,
      );

      final filterState = FilterState(
        selectedGenders: {Gender.male},
      );

      provider.applyFilters(filterState);

      expect(provider.filterState.selectedGenders, {Gender.male});
      expect(provider.avatars.length, 1);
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

      provider = AvatarProvider(
        repository: mockRepository,
        logger: mockLogger,
      );

      provider.applyFilters(
        FilterState(selectedGenders: {Gender.male}),
      );
      provider.clearFilters();

      expect(provider.filterState.hasActiveFilters, false);
      verify(mockLogger.debug(any)).called(3);
    });
  });
}
