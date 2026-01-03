// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'analytics_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StudyTimeDataModel _$StudyTimeDataModelFromJson(Map<String, dynamic> json) =>
    StudyTimeDataModel(
      day: json['day'] as String,
      hours: (json['hours'] as num).toDouble(),
    );

Map<String, dynamic> _$StudyTimeDataModelToJson(StudyTimeDataModel instance) =>
    <String, dynamic>{'day': instance.day, 'hours': instance.hours};

UserAnalyticsModel _$UserAnalyticsModelFromJson(Map<String, dynamic> json) =>
    UserAnalyticsModel(
      studyTimeModels: (json['weeklyStudyTime'] as List<dynamic>)
          .map((e) => StudyTimeDataModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      courseCompletionPercentage: (json['courseCompletionPercentage'] as num)
          .toDouble(),
      coursesInProgress: (json['coursesInProgress'] as num).toInt(),
      completedCourses: (json['completedCourses'] as num).toInt(),
      certificatesEarned: (json['certificatesEarned'] as num).toInt(),
    );

Map<String, dynamic> _$UserAnalyticsModelToJson(UserAnalyticsModel instance) =>
    <String, dynamic>{
      'courseCompletionPercentage': instance.courseCompletionPercentage,
      'coursesInProgress': instance.coursesInProgress,
      'completedCourses': instance.completedCourses,
      'certificatesEarned': instance.certificatesEarned,
      'weeklyStudyTime': instance.studyTimeModels,
    };
