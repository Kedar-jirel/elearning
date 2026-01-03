import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/enrolled_course.dart';
import '../../repositories/learning_repository.dart';

@lazySingleton
class GetEnrolledCourses {
  final LearningRepository repository;

  GetEnrolledCourses(this.repository);

  Future<Either<Failure, List<EnrolledCourse>>> call({required bool isCompleted}) async {
    return await repository.getEnrolledCourses(isCompleted: isCompleted);
  }
}
