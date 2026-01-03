import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/course.dart';

part 'course_model.g.dart';

@JsonSerializable()
class CourseModel extends Course {
  const CourseModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'instructor') required super.instructor,
    @JsonKey(name: 'thumbnailUrl') required super.thumbnailUrl,
    @JsonKey(name: 'rating') required super.rating,
    @JsonKey(name: 'duration') required super.duration,
    @JsonKey(name: 'category') required super.category,
    @JsonKey(name: 'price') required super.price,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) => _$CourseModelFromJson(json);
  Map<String, dynamic> toJson() => _$CourseModelToJson(this);
}
