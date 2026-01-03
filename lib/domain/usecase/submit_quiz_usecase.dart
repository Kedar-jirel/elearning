import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import '../repository/quiz_repository.dart';

@lazySingleton
class SubmitQuizUseCase {
  final QuizRepository _repository;

  SubmitQuizUseCase(this._repository);

  Future<Either<ApiError, void>> call(String quizId, Map<String, int> answers) {
    return _repository.submitQuiz(quizId, answers);
  }
}
