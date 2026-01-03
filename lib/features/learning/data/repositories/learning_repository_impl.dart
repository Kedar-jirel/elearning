import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../domain/entities/enrolled_course.dart';
import '../../../../domain/entities/course_detail.dart';
import '../../../../domain/repositories/learning_repository.dart';
import '../datasources/mock_learning_datasource.dart';

@LazySingleton(as: LearningRepository)
class LearningRepositoryImpl implements LearningRepository {
  final LearningDataSource dataSource;

  LearningRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<EnrolledCourse>>> getEnrolledCourses({required bool isCompleted}) async {
    try {
      final courses = await dataSource.getEnrolledCourses(isCompleted: isCompleted);
      return Right(courses);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CourseDetail>> getCourseDetail(String courseId) async {
    try {
      final detail = await dataSource.getCourseDetail(courseId);
      return Right(detail);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
