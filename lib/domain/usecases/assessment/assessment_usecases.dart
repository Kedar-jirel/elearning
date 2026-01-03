import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/quiz.dart';
import '../../entities/learning_stats.dart';
import '../../repositories/assessment_repository.dart';

@lazySingleton
class GetQuiz {
  final AssessmentRepository repository;

  GetQuiz(this.repository);

  Future<Either<Failure, Quiz>> call(String quizId) async {
    return await repository.getQuiz(quizId);
  }
}

@lazySingleton
class GetLearningStats {
  final AssessmentRepository repository;

  GetLearningStats(this.repository);

  Future<Either<Failure, LearningStats>> call() async {
    return await repository.getLearningStats();
  }
}

@lazySingleton
class SubmitQuizScore {
  final AssessmentRepository repository;

  SubmitQuizScore(this.repository);

  Future<Either<Failure, void>> call(String quizId, int score) async {
    return await repository.submitQuizScore(quizId, score);
  }
}
