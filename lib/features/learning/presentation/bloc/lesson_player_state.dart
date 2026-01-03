part of 'lesson_player_bloc.dart';

abstract class LessonPlayerState extends Equatable {
  const LessonPlayerState();
  @override
  List<Object> get props => [];
}

class LessonPlayerInitial extends LessonPlayerState {}

class LessonPlayerLoaded extends LessonPlayerState {
  final String activeLessonId;
  const LessonPlayerLoaded(this.activeLessonId);
  @override
  List<Object> get props => [activeLessonId];
}
