import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/course_detail.dart';
import '../../../../domain/entities/lesson.dart';
import 'lesson_model.dart';

part 'course_detail_model.g.dart';

@JsonSerializable()
class CourseDetailModel extends CourseDetail {
  const CourseDetailModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'description') required super.description,
    @JsonKey(name: 'instructor') required InstructorModel super.instructor,
    @JsonKey(name: 'rating') required super.rating,
    @JsonKey(name: 'enrolledCount') required super.enrolledCount,
    @JsonKey(name: 'lessons') required List<LessonModel> super.lessons,
    @JsonKey(name: 'reviews') required List<ReviewModel> super.reviews,
  });

  @override
  @JsonKey(name: 'instructor', toJson: _instructorToJson)
  Instructor get instructor => super.instructor;

  @override
  @JsonKey(name: 'lessons', toJson: _lessonsToJson)
  List<Lesson> get lessons => super.lessons;

  @override
  @JsonKey(name: 'reviews', toJson: _reviewsToJson)
  List<Review> get reviews => super.reviews;

  factory CourseDetailModel.fromJson(Map<String, dynamic> json) => _$CourseDetailModelFromJson(json);
  Map<String, dynamic> toJson() => _$CourseDetailModelToJson(this);
}

Map<String, dynamic> _instructorToJson(Instructor instructor) => (instructor as InstructorModel).toJson();
List<Map<String, dynamic>> _lessonsToJson(List<Lesson> lessons) => lessons.map((e) => (e as LessonModel).toJson()).toList();
List<Map<String, dynamic>> _reviewsToJson(List<Review> reviews) => reviews.map((e) => (e as ReviewModel).toJson()).toList();

@JsonSerializable()
class InstructorModel extends Instructor {
  const InstructorModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'name') required super.name,
    @JsonKey(name: 'avatarUrl') required super.avatarUrl,
    @JsonKey(name: 'bio') required super.bio,
  });

  factory InstructorModel.fromJson(Map<String, dynamic> json) => _$InstructorModelFromJson(json);
  Map<String, dynamic> toJson() => _$InstructorModelToJson(this);
}

@JsonSerializable()
class ReviewModel extends Review {
  const ReviewModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'userName') required super.userName,
    @JsonKey(name: 'userAvatarUrl') required super.userAvatarUrl,
    @JsonKey(name: 'rating') required super.rating,
    @JsonKey(name: 'comment') required super.comment,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) => _$ReviewModelFromJson(json);
  Map<String, dynamic> toJson() => _$ReviewModelToJson(this);
}
