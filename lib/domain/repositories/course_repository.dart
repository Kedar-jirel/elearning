import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/course.dart';

abstract class CourseRepository {
  Future<Either<Failure, List<Course>>> getCourses({int page = 1, int limit = 10, String? category});
  Future<Either<Failure, List<Course>>> getFeaturedCourses();
  Future<Either<Failure, List<Course>>> searchCourses(String query);
}
