import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/course.dart';
import '../../repositories/course_repository.dart';

@lazySingleton
class GetCourses {
  final CourseRepository repository;

  GetCourses(this.repository);

  Future<Either<Failure, List<Course>>> call({int page = 1, int limit = 10, String? category}) async {
    return await repository.getCourses(page: page, limit: limit, category: category);
  }
}
