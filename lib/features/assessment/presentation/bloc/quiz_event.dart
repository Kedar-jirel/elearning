part of 'quiz_bloc.dart';

abstract class QuizEvent extends Equatable {
  const QuizEvent();
  @override
  List<Object> get props => [];
}

class QuizLoadEvent extends QuizEvent {
  final String quizId;
  const QuizLoadEvent(this.quizId);
  @override
  List<Object> get props => [quizId];
}

class QuizSubmitEvent extends QuizEvent {
  final String quizId;
  final int score;
  const QuizSubmitEvent(this.quizId, this.score);
  @override
  List<Object> get props => [quizId, score];
}
