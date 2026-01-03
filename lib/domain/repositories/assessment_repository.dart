import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/quiz.dart';
import '../entities/learning_stats.dart';

abstract class AssessmentRepository {
  Future<Either<Failure, Quiz>> getQuiz(String quizId);
  Future<Either<Failure, LearningStats>> getLearningStats();
  Future<Either<Failure, void>> submitQuizScore(String quizId, int score);
}
