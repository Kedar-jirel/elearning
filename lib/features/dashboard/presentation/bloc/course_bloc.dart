import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/domain/data/response/course.dart';
import 'package:elearning/domain/usecase/get_courses_usecase.dart';

// Events
abstract class CourseEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchCoursesRequested extends CourseEvent {
  final String? query;
  final String? category;

  FetchCoursesRequested({this.query, this.category});

  @override
  List<Object?> get props => [query, category];
}

// States
abstract class CourseState extends Equatable {
  @override
  List<Object?> get props => [];
}

class CourseInitial extends CourseState {}
class CourseLoading extends CourseState {}
class CourseLoaded extends CourseState {
  final List<Course> courses;
  CourseLoaded(this.courses);
  @override
  List<Object?> get props => [courses];
}
class CourseError extends CourseState {
  final String message;
  CourseError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
@injectable
class CourseBloc extends Bloc<CourseEvent, CourseState> {
  final GetCoursesUseCase _getCoursesUseCase;

  CourseBloc(this._getCoursesUseCase) : super(CourseInitial()) {
    on<FetchCoursesRequested>(_onFetchCoursesRequested);
  }

  Future<void> _onFetchCoursesRequested(FetchCoursesRequested event, Emitter<CourseState> emit) async {
    emit(CourseLoading());
    final result = await _getCoursesUseCase(query: event.query, category: event.category);
    result.fold(
      (error) => emit(CourseError(error.message)),
      (courses) => emit(CourseLoaded(courses)),
    );
  }
}
