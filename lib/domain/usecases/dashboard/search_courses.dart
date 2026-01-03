import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/course.dart';
import '../../repositories/course_repository.dart';

@lazySingleton
class SearchCourses {
  final CourseRepository repository;

  SearchCourses(this.repository);

  Future<Either<Failure, List<Course>>> call(String query) async {
    return await repository.searchCourses(query);
  }
}
