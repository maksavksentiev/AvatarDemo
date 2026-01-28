import 'package:avatar_demo/models/avatar.dart';
import 'package:avatar_demo/models/filter_type.dart';

class FilterUtils {
  static List<FilterOption> getGenderOptions() {
    return const [
      FilterOption(value: 'male', label: 'Men'),
      FilterOption(value: 'female', label: 'Women'),
    ];
  }

  static List<FilterOption> getAgeOptions() {
    return const [
      FilterOption(value: 'youngAdults', label: 'Young adults / 18-24'),
      FilterOption(value: 'adults', label: 'Adults / 25-39'),
      FilterOption(value: 'middleAged', label: 'Middle-aged adults / 40-64'),
      FilterOption(value: 'olderAdults', label: 'Older adults / 65+'),
    ];
  }

  static List<FilterOption> getPoseOptions() {
    return const [
      FilterOption(value: 'standing', label: 'Standing'),
      FilterOption(value: 'sitting', label: 'Sitting'),
      FilterOption(value: 'selfie', label: 'Selfie'),
      FilterOption(value: 'carSelfie', label: 'Car selfie'),
      FilterOption(value: 'walking', label: 'Walking'),
    ];
  }

  static List<FilterOption> getFilterOptions(FilterType type) {
    switch (type) {
      case FilterType.gender:
        return getGenderOptions();
      case FilterType.age:
        return getAgeOptions();
      case FilterType.pose:
        return getPoseOptions();
    }
  }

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
