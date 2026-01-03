import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/enrolled_course.dart';
import '../entities/course_detail.dart';

abstract class LearningRepository {
  Future<Either<Failure, List<EnrolledCourse>>> getEnrolledCourses({required bool isCompleted});
  Future<Either<Failure, CourseDetail>> getCourseDetail(String courseId);
}
