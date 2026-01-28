enum FilterType {
  gender,
  age,
  pose,
}

extension FilterTypeExtension on FilterType {
  String get label => switch (this) {
    FilterType.gender => 'Gender',
    FilterType.age => 'Age',
    FilterType.pose => 'Pose',
  };
}


