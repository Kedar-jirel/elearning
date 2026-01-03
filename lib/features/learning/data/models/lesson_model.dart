import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/lesson.dart';

part 'lesson_model.g.dart';

@JsonSerializable()
class LessonModel extends Lesson {
  const LessonModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'duration') required super.duration,
    @JsonKey(name: 'isCompleted') required super.isCompleted,
  });

  factory LessonModel.fromJson(Map<String, dynamic> json) => _$LessonModelFromJson(json);
  Map<String, dynamic> toJson() => _$LessonModelToJson(this);
}
