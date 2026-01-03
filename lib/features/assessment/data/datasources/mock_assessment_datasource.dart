import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/quiz_model.dart';
import '../models/learning_stats_model.dart';

abstract class AssessmentDataSource {
  Future<QuizModel> getQuiz(String quizId);
  Future<LearningStatsModel> getLearningStats();
  Future<void> submitQuizScore(String quizId, int score);
}

@LazySingleton(as: AssessmentDataSource)
class MockAssessmentDataSource implements AssessmentDataSource {
  @override
  Future<QuizModel> getQuiz(String quizId) async {
    final String response = await rootBundle.loadString('assets/json/quiz.json');
    final Map<String, dynamic> data = json.decode(response);
    return QuizModel.fromJson(data);
  }

  @override
  Future<LearningStatsModel> getLearningStats() async {
    final String response = await rootBundle.loadString('assets/json/analytics.json');
    final Map<String, dynamic> data = json.decode(response);
    return LearningStatsModel.fromJson(data);
  }

  @override
  Future<void> submitQuizScore(String quizId, int score) async {
    // Mock logic
  }
}
