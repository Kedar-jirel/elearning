import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/domain/data/response/course.dart';
import 'package:elearning/domain/repository/course_repository.dart';

@lazySingleton
class GetCoursesUseCase {
  final CourseRepository _repository;

  GetCoursesUseCase(this._repository);

  Future<Either<ApiError, List<Course>>> call({String? query, String? category}) {
    if (query != null && query.isNotEmpty) {
      return _repository.searchCourses(query);
    } else if (category != null && category.isNotEmpty) {
      return _repository.getCoursesByCategory(category);
    } else {
      return _repository.getFeaturedCourses();
    }
  }
}
