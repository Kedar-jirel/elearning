import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/core/network/network_service.dart';
import 'package:elearning/domain/entities/quiz.dart';
import 'package:elearning/domain/repository/quiz_repository.dart';
import '../models/quiz_model.dart';

@LazySingleton(as: QuizRepository)
class QuizRepositoryImpl implements QuizRepository {
  final NetworkService _networkService;

  QuizRepositoryImpl(this._networkService);

  @override
  Future<Either<ApiError, Quiz>> getQuiz(String quizId) async {
    try {
      final response = await _networkService.get('/assessment/quizzes/$quizId');
      if (response.statusCode == 200) {
        return Right(QuizModel.fromJson(response.data));
      }
      return Left(ApiError(message: 'Failed to fetch quiz'));
    } catch (e) {
      return Left(ApiError(message: e.toString()));
    }
  }

  @override
  Future<Either<ApiError, void>> submitQuiz(String quizId, Map<String, int> answers) async {
    try {
      final response = await _networkService.post(
        '/assessment/quizzes/$quizId/submit',
        data: answers,
      );
      if (response.statusCode == 200) {
        return const Right(null);
      }
      return Left(ApiError(message: 'Failed to submit quiz'));
    } catch (e) {
      return Left(ApiError(message: e.toString()));
    }
  }
}
