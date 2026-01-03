import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../domain/entities/course.dart';
import '../../../../domain/repositories/course_repository.dart';
import '../datasources/mock_dashboard_datasource.dart';

@LazySingleton(as: CourseRepository)
class CourseRepositoryImpl implements CourseRepository {
  final DashboardDataSource dataSource;

  CourseRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<Course>>> getCourses({int page = 1, int limit = 10, String? category}) async {
    try {
      final courses = await dataSource.getCourses();
      
      // Simulate filtering and pagination
      var filteredCourses = courses;
      if (category != null) {
        filteredCourses = courses.where((c) => c.category == category).toList();
      }

      final startIndex = (page - 1) * limit;
      final endIndex = startIndex + limit;
      
      if (startIndex >= filteredCourses.length) {
        return const Right([]);
      }

      final paginatedCourses = filteredCourses.sublist(
        startIndex,
        endIndex > filteredCourses.length ? filteredCourses.length : endIndex,
      );

      return Right(paginatedCourses);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Course>>> getFeaturedCourses() async {
    try {
      final courses = await dataSource.getCourses();
      // Mock logic: return top 3 rated courses
      courses.sort((a, b) => b.rating.compareTo(a.rating));
      return Right(courses.take(3).toList());
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<Course>>> searchCourses(String query) async {
    try {
      final courses = await dataSource.getCourses();
      final filtered = courses
          .where((c) => c.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
      return Right(filtered);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
