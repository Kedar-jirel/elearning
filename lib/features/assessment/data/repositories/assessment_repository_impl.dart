import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../domain/entities/quiz.dart';
import '../../../../domain/entities/learning_stats.dart';
import '../../../../domain/repositories/assessment_repository.dart';
import '../datasources/mock_assessment_datasource.dart';

@LazySingleton(as: AssessmentRepository)
class AssessmentRepositoryImpl implements AssessmentRepository {
  final AssessmentDataSource dataSource;

  AssessmentRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, Quiz>> getQuiz(String quizId) async {
    try {
      final quiz = await dataSource.getQuiz(quizId);
      return Right(quiz);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, LearningStats>> getLearningStats() async {
    try {
      final stats = await dataSource.getLearningStats();
      return Right(stats);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> submitQuizScore(String quizId, int score) async {
    try {
      await dataSource.submitQuizScore(quizId, score);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
