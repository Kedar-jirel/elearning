import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import '../entities/quiz.dart';
import '../repository/quiz_repository.dart';

@lazySingleton
class GetQuizUseCase {
  final QuizRepository _repository;

  GetQuizUseCase(this._repository);

  Future<Either<ApiError, Quiz>> call(String quizId) {
    return _repository.getQuiz(quizId);
  }
}
