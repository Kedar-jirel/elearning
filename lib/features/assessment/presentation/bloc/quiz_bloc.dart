import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/quiz.dart';
import '../../../../domain/usecases/assessment/assessment_usecases.dart';

part 'quiz_event.dart';
part 'quiz_state.dart';

@injectable
class QuizBloc extends Bloc<QuizEvent, QuizState> {
  final GetQuiz getQuiz;
  final SubmitQuizScore submitQuizScore;

  QuizBloc(this.getQuiz, this.submitQuizScore) : super(QuizInitial()) {
    on<QuizLoadEvent>(_onLoadQuiz);
    on<QuizSubmitEvent>(_onSubmitScore);
  }

  Future<void> _onLoadQuiz(QuizLoadEvent event, Emitter<QuizState> emit) async {
    emit(QuizLoading());
    final result = await getQuiz(event.quizId);
    result.fold(
      (failure) => emit(QuizError(failure.message)),
      (quiz) => emit(QuizLoaded(quiz)),
    );
  }

  Future<void> _onSubmitScore(QuizSubmitEvent event, Emitter<QuizState> emit) async {
    // Ideally we might want to emit a submitting state, then success
    // Using current state or a dedicated submission state
    await submitQuizScore(event.quizId, event.score);
    // Assuming navigation or success message handled by listener
  }
}
