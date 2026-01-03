import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/course_detail.dart';
import '../../repositories/learning_repository.dart';

@lazySingleton
class GetCourseDetail {
  final LearningRepository repository;

  GetCourseDetail(this.repository);

  Future<Either<Failure, CourseDetail>> call(String courseId) async {
    return await repository.getCourseDetail(courseId);
  }
}
