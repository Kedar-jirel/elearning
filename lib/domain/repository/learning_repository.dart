import 'package:dartz/dartz.dart';
import 'package:elearning/core/error/api_error.dart';
import '../data/response/learning/lesson.dart';
import '../data/response/learning/enrolled_course.dart';

abstract class LearningRepository {
  Future<Either<ApiError, List<EnrolledCourse>>> getMyCourses();
  Future<Either<ApiError, List<Lesson>>> getCourseContent(String courseId);
  Future<Either<ApiError, void>> markLessonAsCompleted(String lessonId);
}
