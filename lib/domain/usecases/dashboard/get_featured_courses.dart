import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/course.dart';
import '../../repositories/course_repository.dart';

@lazySingleton
class GetFeaturedCourses {
  final CourseRepository repository;

  GetFeaturedCourses(this.repository);

  Future<Either<Failure, List<Course>>> call() async {
    return await repository.getFeaturedCourses();
  }
}
