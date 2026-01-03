part of 'lesson_player_bloc.dart';

abstract class LessonPlayerEvent extends Equatable {
  const LessonPlayerEvent();
  @override
  List<Object> get props => [];
}

class LessonPlayerLoadEvent extends LessonPlayerEvent {
  final String lessonId;
  const LessonPlayerLoadEvent(this.lessonId);
  @override
  List<Object> get props => [lessonId];
}
