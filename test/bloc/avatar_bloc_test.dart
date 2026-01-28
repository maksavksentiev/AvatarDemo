import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:avatar_demo/bloc/avatar_bloc.dart';
import 'package:avatar_demo/bloc/avatar_event.dart';
import 'package:avatar_demo/bloc/avatar_state.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_state.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';
import 'package:avatar_demo/utils/logger.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';

import 'avatar_bloc_test.mocks.dart';

@GenerateMocks([IAvatarRepository, AppLogger])
void main() {
  late AvatarBloc bloc;
  late MockIAvatarRepository mockRepository;
  late MockAppLogger mockLogger;

  setUp(() {
    mockRepository = MockIAvatarRepository();
    mockLogger = MockAppLogger();
  });

  group('AvatarBloc', () {
    test('initial state is AvatarInitial', () {
      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      expect(bloc.state, const AvatarInitial());
    });

    test('LoadAvatars emits loading then loaded state', () async {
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

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: const FilterState(),
          ),
        ]),
      );

      verify(mockRepository.getAllAvatars()).called(1);
      verify(mockLogger.info(any)).called(2);
    });

    test('LoadAvatars emits error state on failure', () async {
      when(mockRepository.getAllAvatars()).thenThrow(Exception('Test error'));

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          const AvatarError('Failed to load avatars: Exception: Test error'),
        ]),
      );

      verify(mockLogger.error(any, any, any)).called(1);
    });

    test('ApplyFilters filters avatars correctly', () async {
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

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());
      bloc.add(ApplyFilters(
        FilterState(selectedGenders: {Gender.male}),
      ));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          AvatarLoaded(
            avatars: allAvatars,
            filterState: const FilterState(),
          ),
          AvatarLoaded(
            avatars: filteredAvatars,
            filterState: FilterState(selectedGenders: {Gender.male}),
          ),
        ]),
      );
    });

    test('ClearFilters resets filters and shows all avatars', () async {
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
        genders: {Gender.male},
        ageRanges: null,
        poses: null,
      )).thenReturn(testAvatars);

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());
      bloc.add(ApplyFilters(
        FilterState(selectedGenders: {Gender.male}),
      ));
      bloc.add(const ClearFilters());

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: const FilterState(),
          ),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: FilterState(selectedGenders: {Gender.male}),
          ),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: const FilterState(),
          ),
        ]),
      );
    });

    test('UpdateGenderFilter updates gender filter', () async {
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
        genders: {Gender.male},
        ageRanges: null,
        poses: null,
      )).thenReturn(testAvatars);

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());
      bloc.add(const UpdateGenderFilter({Gender.male}));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: const FilterState(),
          ),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: FilterState(selectedGenders: {Gender.male}),
          ),
        ]),
      );
    });

    test('ApplyFilters handles errors correctly', () async {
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
        genders: {Gender.male},
        ageRanges: null,
        poses: null,
      )).thenThrow(Exception('Filter error'));

      bloc = AvatarBloc(
        repository: mockRepository,
        logger: mockLogger,
      );

      bloc.add(const LoadAvatars());
      bloc.add(ApplyFilters(
        FilterState(selectedGenders: {Gender.male}),
      ));

      await expectLater(
        bloc.stream,
        emitsInOrder([
          const AvatarLoading(),
          AvatarLoaded(
            avatars: testAvatars,
            filterState: const FilterState(),
          ),
          const AvatarError('Failed to apply filters: Exception: Filter error'),
        ]),
      );

      verify(mockLogger.error(any, any, any)).called(1);
    });
  });
}
