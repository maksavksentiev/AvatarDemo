import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/data/avatar_repository_interface.dart';

/// Concrete implementation of avatar repository
/// Currently uses in-memory data, but can be extended to use API/database
class AvatarRepository implements IAvatarRepository {
  static final List<Avatar> _avatars = [
    const Avatar(
      id: '1',
      name: 'Jennifer',
      imageUrl: 'https://i.pravatar.cc/150?img=1',
      gender: Gender.female,
      ageRange: AgeRange.youngAdults,
      pose: Pose.standing,
    ),
    const Avatar(
      id: '2',
      name: 'Mary',
      imageUrl: 'https://i.pravatar.cc/150?img=2',
      gender: Gender.female,
      ageRange: AgeRange.middleAged,
      pose: Pose.sitting,
    ),
    const Avatar(
      id: '3',
      name: 'James',
      imageUrl: 'https://i.pravatar.cc/150?img=3',
      gender: Gender.male,
      ageRange: AgeRange.adults,
      pose: Pose.standing,
    ),
    const Avatar(
      id: '4',
      name: 'Sarah',
      imageUrl: 'https://i.pravatar.cc/150?img=4',
      gender: Gender.female,
      ageRange: AgeRange.youngAdults,
      pose: Pose.selfie,
    ),
    const Avatar(
      id: '5',
      name: 'John',
      imageUrl: 'https://i.pravatar.cc/150?img=5',
      gender: Gender.male,
      ageRange: AgeRange.adults,
      pose: Pose.walking,
    ),
    const Avatar(
      id: '6',
      name: 'Emma',
      imageUrl: 'https://i.pravatar.cc/150?img=6',
      gender: Gender.female,
      ageRange: AgeRange.middleAged,
      pose: Pose.carSelfie,
    ),
    const Avatar(
      id: '7',
      name: 'Michael',
      imageUrl: 'https://i.pravatar.cc/150?img=7',
      gender: Gender.male,
      ageRange: AgeRange.olderAdults,
      pose: Pose.sitting,
    ),
    const Avatar(
      id: '8',
      name: 'Lisa',
      imageUrl: 'https://i.pravatar.cc/150?img=8',
      gender: Gender.female,
      ageRange: AgeRange.adults,
      pose: Pose.standing,
    ),
    const Avatar(
      id: '9',
      name: 'Daniel',
      imageUrl: 'https://i.pravatar.cc/150?img=9',
      gender: Gender.male,
      ageRange: AgeRange.youngAdults,
      pose: Pose.selfie,
    ),
    const Avatar(
      id: '10',
      name: 'Anna',
      imageUrl: 'https://i.pravatar.cc/150?img=10',
      gender: Gender.female,
      ageRange: AgeRange.middleAged,
      pose: Pose.walking,
    ),
    const Avatar(
      id: '11',
      name: 'Robert',
      imageUrl: 'https://i.pravatar.cc/150?img=11',
      gender: Gender.male,
      ageRange: AgeRange.adults,
      pose: Pose.carSelfie,
    ),
    const Avatar(
      id: '12',
      name: 'Sophia',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      gender: Gender.female,
      ageRange: AgeRange.youngAdults,
      pose: Pose.sitting,
    ),
  ];

  @override
  List<Avatar> getAllAvatars() {
    return List.unmodifiable(_avatars);
  }

  @override
  List<Avatar> filterAvatars({
    Set<Gender>? genders,
    Set<AgeRange>? ageRanges,
    Set<Pose>? poses,
  }) {
    return _avatars.where((avatar) {
      final genderMatch = genders == null || genders.isEmpty || genders.contains(avatar.gender);
      final ageMatch = ageRanges == null || ageRanges.isEmpty || ageRanges.contains(avatar.ageRange);
      final poseMatch = poses == null || poses.isEmpty || poses.contains(avatar.pose);
      
      return genderMatch && ageMatch && poseMatch;
    }).toList();
  }
}
