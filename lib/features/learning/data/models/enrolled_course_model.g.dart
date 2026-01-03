// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'enrolled_course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EnrolledCourseModel _$EnrolledCourseModelFromJson(Map<String, dynamic> json) =>
    EnrolledCourseModel(
      id: json['id'] as String,
      title: json['title'] as String,
      instructor: json['instructor'] as String,
      thumbnailUrl: json['thumbnailUrl'] as String,
      progress: (json['progress'] as num?)?.toDouble() ?? 0.0,
      percent: json['percent'] as String,
      lastAccessed: json['lastAccessed'] as String?,
      completedDate: json['completedDate'] as String?,
      certificateUrl: json['certificateUrl'] as String?,
    );

Map<String, dynamic> _$EnrolledCourseModelToJson(
  EnrolledCourseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'instructor': instance.instructor,
  'thumbnailUrl': instance.thumbnailUrl,
  'progress': instance.progress,
  'percent': instance.percent,
  'lastAccessed': instance.lastAccessed,
  'completedDate': instance.completedDate,
  'certificateUrl': instance.certificateUrl,
};
