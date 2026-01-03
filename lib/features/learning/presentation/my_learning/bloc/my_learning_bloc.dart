import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/domain/data/response/learning/enrolled_course.dart';
import 'package:elearning/domain/repository/learning_repository.dart';

// Events
abstract class MyLearningEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchMyCoursesRequested extends MyLearningEvent {}

// States
abstract class MyLearningState extends Equatable {
  @override
  List<Object?> get props => [];
}

class MyLearningInitial extends MyLearningState {}
class MyLearningLoading extends MyLearningState {}
class MyLearningLoaded extends MyLearningState {
  final List<EnrolledCourse> courses;
  MyLearningLoaded(this.courses);
  @override
  List<Object?> get props => [courses];
}
class MyLearningError extends MyLearningState {
  final String message;
  MyLearningError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
@injectable
class MyLearningBloc extends Bloc<MyLearningEvent, MyLearningState> {
  final LearningRepository _repository;

  MyLearningBloc(this._repository) : super(MyLearningInitial()) {
    on<FetchMyCoursesRequested>(_onFetchMyCoursesRequested);
  }

  Future<void> _onFetchMyCoursesRequested(FetchMyCoursesRequested event, Emitter<MyLearningState> emit) async {
    emit(MyLearningLoading());
    final result = await _repository.getMyCourses();
    result.fold(
      (error) => emit(MyLearningError(error.message)),
      (courses) => emit(MyLearningLoaded(courses)),
    );
  }
}
