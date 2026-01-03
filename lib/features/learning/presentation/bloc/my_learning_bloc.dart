import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/enrolled_course.dart';
import '../../../../domain/usecases/learning/get_enrolled_courses.dart';

part 'my_learning_event.dart';
part 'my_learning_state.dart';

@injectable
class MyLearningBloc extends Bloc<MyLearningEvent, MyLearningState> {
  final GetEnrolledCourses getEnrolledCourses;

  MyLearningBloc(this.getEnrolledCourses) : super(MyLearningInitial()) {
    on<MyLearningLoadEvent>(_onLoadCourses);
  }

  Future<void> _onLoadCourses(MyLearningLoadEvent event, Emitter<MyLearningState> emit) async {
    emit(MyLearningLoading());
    final result = await getEnrolledCourses(isCompleted: event.isCompleted);
    result.fold(
      (failure) => emit(MyLearningError(failure.message)),
      (courses) => emit(MyLearningLoaded(courses)),
    );
  }
}
