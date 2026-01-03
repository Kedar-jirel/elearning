part of 'my_learning_bloc.dart';

abstract class MyLearningState extends Equatable {
  const MyLearningState();
  @override
  List<Object> get props => [];
}

class MyLearningInitial extends MyLearningState {}

class MyLearningLoading extends MyLearningState {}

class MyLearningLoaded extends MyLearningState {
  final List<EnrolledCourse> courses;
  const MyLearningLoaded(this.courses);
  @override
  List<Object> get props => [courses];
}

class MyLearningError extends MyLearningState {
  final String message;
  const MyLearningError(this.message);
  @override
  List<Object> get props => [message];
}
