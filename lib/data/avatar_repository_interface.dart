import 'package:avatar_demo/models/avatar.dart';

/// Interface for avatar repository operations
/// Allows for easy testing and swapping implementations (local, API, etc.)
abstract class IAvatarRepository {
  /// Get all avatars
  /// Returns a list of all available avatars
  List<Avatar> getAllAvatars();

  /// Filter avatars based on criteria
  /// [genders] - Optional set of genders to filter by
  /// [ageRanges] - Optional set of age ranges to filter by
  /// [poses] - Optional set of poses to filter by
  /// Returns filtered list of avatars matching ALL criteria
  List<Avatar> filterAvatars({
    Set<Gender>? genders,
    Set<AgeRange>? ageRanges,
    Set<Pose>? poses,
  });
}
