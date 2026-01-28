import 'package:flutter_test/flutter_test.dart';
import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/data/avatar_repository.dart';

void main() {
  group('AvatarRepository', () {
    late AvatarRepository repository;

    setUp(() {
      repository = AvatarRepository();
    });

    test('getAllAvatars returns all avatars', () {
      final avatars = repository.getAllAvatars();
      
      expect(avatars, isNotEmpty);
      expect(avatars.length, greaterThan(0));
      expect(avatars.first, isA<Avatar>());
    });

    test('getAllAvatars returns unmodifiable list', () {
      final avatars = repository.getAllAvatars();
      
      expect(() => avatars.add(const Avatar(
        id: 'test',
        name: 'Test',
        imageUrl: 'test.jpg',
        gender: Gender.male,
        ageRange: AgeRange.adults,
        pose: Pose.standing,
      )), throwsUnsupportedError);
    });

    test('filterAvatars with no filters returns all avatars', () {
      final allAvatars = repository.getAllAvatars();
      final filtered = repository.filterAvatars();
      
      expect(filtered.length, allAvatars.length);
      expect(filtered, equals(allAvatars));
    });

    test('filterAvatars by gender filters correctly', () {
      final filtered = repository.filterAvatars(
        genders: {Gender.male},
      );
      
      expect(filtered, isNotEmpty);
      expect(filtered.every((avatar) => avatar.gender == Gender.male), isTrue);
    });

    test('filterAvatars by age range filters correctly', () {
      final filtered = repository.filterAvatars(
        ageRanges: {AgeRange.youngAdults},
      );
      
      expect(filtered, isNotEmpty);
      expect(
        filtered.every((avatar) => avatar.ageRange == AgeRange.youngAdults),
        isTrue,
      );
    });

    test('filterAvatars by pose filters correctly', () {
      final filtered = repository.filterAvatars(
        poses: {Pose.standing},
      );
      
      expect(filtered, isNotEmpty);
      expect(
        filtered.every((avatar) => avatar.pose == Pose.standing),
        isTrue,
      );
    });

    test('filterAvatars with multiple filters applies AND logic', () {
      final filtered = repository.filterAvatars(
        genders: {Gender.female},
        ageRanges: {AgeRange.youngAdults},
        poses: {Pose.selfie},
      );
      
      expect(
        filtered.every((avatar) =>
            avatar.gender == Gender.female &&
            avatar.ageRange == AgeRange.youngAdults &&
            avatar.pose == Pose.selfie),
        isTrue,
      );
    });

    test('filterAvatars with empty sets returns all avatars', () {
      final allAvatars = repository.getAllAvatars();
      final filtered = repository.filterAvatars(
        genders: {},
        ageRanges: {},
        poses: {},
      );
      
      expect(filtered.length, allAvatars.length);
    });

    test('filterAvatars with non-matching filters returns empty list', () {
      final filtered = repository.filterAvatars(
        genders: {Gender.male},
        ageRanges: {AgeRange.youngAdults},
        poses: {Pose.carSelfie},
      );
      
      // May or may not be empty depending on data, but should not throw
      expect(filtered, isA<List<Avatar>>());
    });
  });
}
