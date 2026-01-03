import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'lesson_player_event.dart';
part 'lesson_player_state.dart';

@injectable
class LessonPlayerBloc extends Bloc<LessonPlayerEvent, LessonPlayerState> {
  LessonPlayerBloc() : super(LessonPlayerInitial()) {
    on<LessonPlayerLoadEvent>((event, emit) {
      // Mock logic for now as it relies on complex video player state logic
      emit(LessonPlayerLoaded(event.lessonId));
    });
  }
}
