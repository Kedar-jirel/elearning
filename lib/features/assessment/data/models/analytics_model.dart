import 'package:json_annotation/json_annotation.dart';
import 'package:elearning/domain/data/response/assessment/analytics.dart';

part 'analytics_model.g.dart';

@JsonSerializable()
class StudyTimeDataModel extends StudyTimeData {
  const StudyTimeDataModel({required super.day, required super.hours});

  factory StudyTimeDataModel.fromJson(Map<String, dynamic> json) => _$StudyTimeDataModelFromJson(json);
  Map<String, dynamic> toJson() => _$StudyTimeDataModelToJson(this);

  StudyTimeData toEntity() => StudyTimeData(day: day, hours: hours);
}

@JsonSerializable()
class UserAnalyticsModel extends UserAnalytics {
  @JsonKey(name: 'weeklyStudyTime')
  final List<StudyTimeDataModel> studyTimeModels;

  const UserAnalyticsModel({
    required this.studyTimeModels,
    required super.courseCompletionPercentage,
    required super.coursesInProgress,
    required super.completedCourses,
    required super.certificatesEarned,
  }) : super(weeklyStudyTime: studyTimeModels);

  factory UserAnalyticsModel.fromJson(Map<String, dynamic> json) => _$UserAnalyticsModelFromJson(json);
  Map<String, dynamic> toJson() => _$UserAnalyticsModelToJson(this);

  UserAnalytics toEntity() => UserAnalytics(
    weeklyStudyTime: studyTimeModels.map((e) => e.toEntity()).toList(),
    courseCompletionPercentage: courseCompletionPercentage,
    coursesInProgress: coursesInProgress,
    completedCourses: completedCourses,
    certificatesEarned: certificatesEarned,
  );
}
