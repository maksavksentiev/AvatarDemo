import 'package:equatable/equatable.dart';

enum Gender {
  male,
  female,
}

extension GenderExtension on Gender {
  String get label => this == Gender.male ? 'Male' : 'Female';
}

enum AgeRange {
  youngAdults, // 18-24
  adults, // 25-39
  middleAged, // 40-64
  olderAdults, // 65+
}

extension AgeRangeExtension on AgeRange {
  String get label => this == AgeRange.youngAdults ? 'Young adults / 18-24' : this == AgeRange.adults ? 'Adults / 25-39' : this == AgeRange.middleAged ? 'Middle-aged adults / 40-64' : 'Older adults / 65+';
}

enum Pose {
  standing,
  sitting,
  selfie,
  carSelfie,
  walking,
}

extension PoseExtension on Pose {
  String get label => this == Pose.standing ? 'Standing' : this == Pose.sitting ? 'Sitting' : this == Pose.selfie ? 'Selfie' : this == Pose.carSelfie ? 'Car selfie' : 'Walking';
}

class Avatar extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final Gender gender;
  final AgeRange ageRange;
  final Pose pose;

  const Avatar({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.gender,
    required this.ageRange,
    required this.pose,
  });

  @override
  List<Object?> get props => [id, name, imageUrl, gender, ageRange, pose];
}
