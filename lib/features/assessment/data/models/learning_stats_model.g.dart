// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LearningStatsModel _$LearningStatsModelFromJson(Map<String, dynamic> json) =>
    LearningStatsModel(
      completedCourses: (json['completedCourses'] as num).toInt(),
      hoursSpent: (json['hoursSpent'] as num).toInt(),
      certificatesEarned: (json['certificatesEarned'] as num).toInt(),
      weeklyActivity: (json['weeklyActivity'] as List<dynamic>)
          .map((e) => (e as num).toDouble())
          .toList(),
    );

Map<String, dynamic> _$LearningStatsModelToJson(LearningStatsModel instance) =>
    <String, dynamic>{
      'completedCourses': instance.completedCourses,
      'hoursSpent': instance.hoursSpent,
      'certificatesEarned': instance.certificatesEarned,
      'weeklyActivity': instance.weeklyActivity,
    };
