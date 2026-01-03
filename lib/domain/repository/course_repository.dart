import 'package:dartz/dartz.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/domain/data/response/course.dart';

abstract class CourseRepository {
  Future<Either<ApiError, List<Course>>> getFeaturedCourses();
  Future<Either<ApiError, List<Course>>> searchCourses(String query);
  Future<Either<ApiError, List<Course>>> getCoursesByCategory(String category);
}
