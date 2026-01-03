import 'package:dartz/dartz.dart';
import 'package:elearning/core/error/api_error.dart';
import '../entities/quiz.dart';

abstract class QuizRepository {
  Future<Either<ApiError, Quiz>> getQuiz(String quizId);
  Future<Either<ApiError, void>> submitQuiz(String quizId, Map<String, int> answers);
}
