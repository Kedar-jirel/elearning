import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/course_detail.dart';
import '../../../../domain/usecases/learning/get_course_detail.dart';

part 'course_detail_event.dart';
part 'course_detail_state.dart';

@injectable
class CourseDetailBloc extends Bloc<CourseDetailEvent, CourseDetailState> {
  final GetCourseDetail getCourseDetail;

  CourseDetailBloc(this.getCourseDetail) : super(CourseDetailInitial()) {
    on<CourseDetailLoadEvent>(_onLoadDetail);
  }

  Future<void> _onLoadDetail(CourseDetailLoadEvent event, Emitter<CourseDetailState> emit) async {
    emit(CourseDetailLoading());
    final result = await getCourseDetail(event.courseId);
    result.fold(
      (failure) => emit(CourseDetailError(failure.message)),
      (detail) => emit(CourseDetailLoaded(detail)),
    );
  }
}
