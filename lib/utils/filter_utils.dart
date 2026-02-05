import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_type.dart';

class FilterUtils {
  static Gender? genderFromString(String value) {
    switch (value) {
      case 'male':
        return Gender.male;
      case 'female':
        return Gender.female;
      default:
        return null;
    }
  }

  static AgeRange? ageRangeFromString(String value) {
    switch (value) {
      case 'youngAdults':
        return AgeRange.youngAdults;
      case 'adults':
        return AgeRange.adults;
      case 'middleAged':
        return AgeRange.middleAged;
      case 'olderAdults':
        return AgeRange.olderAdults;
      default:
        return null;
    }
  }

  static Pose? poseFromString(String value) {
    switch (value) {
      case 'standing':
        return Pose.standing;
      case 'sitting':
        return Pose.sitting;
      case 'selfie':
        return Pose.selfie;
      case 'carSelfie':
        return Pose.carSelfie;
      case 'walking':
        return Pose.walking;
      default:
        return null;
    }
  }
}

class FilterOption {
  final String value;
  final String label;

  const FilterOption({
    required this.value,
    required this.label,
  });
}
