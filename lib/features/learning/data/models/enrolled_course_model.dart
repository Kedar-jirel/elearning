import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/enrolled_course.dart';

part 'enrolled_course_model.g.dart';

@JsonSerializable()
class EnrolledCourseModel extends EnrolledCourse {
  const EnrolledCourseModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'instructor') required super.instructor,
    @JsonKey(name: 'thumbnailUrl') required super.thumbnailUrl,
    @JsonKey(name: 'progress') super.progress = 0.0,
    @JsonKey(name: 'percent') required super.percent,
    @JsonKey(name: 'lastAccessed') super.lastAccessed,
    @JsonKey(name: 'completedDate') super.completedDate,
    @JsonKey(name: 'certificateUrl') super.certificateUrl,
  });

  factory EnrolledCourseModel.fromJson(Map<String, dynamic> json) => _$EnrolledCourseModelFromJson(json);
  Map<String, dynamic> toJson() => _$EnrolledCourseModelToJson(this);
}
