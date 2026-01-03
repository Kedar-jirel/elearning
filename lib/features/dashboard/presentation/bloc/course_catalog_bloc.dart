import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/course.dart';
import '../../../../domain/usecases/dashboard/get_courses.dart';
import '../../../../domain/usecases/dashboard/search_courses.dart';
import 'package:stream_transform/stream_transform.dart';

part 'course_catalog_event.dart';
part 'course_catalog_state.dart';

const _duration = Duration(milliseconds: 300);

EventTransformer<Event> debounce<Event>(Duration duration) {
  return (events, mapper) => events.debounce(duration).switchMap(mapper);
}

@injectable
class CourseCatalogBloc extends Bloc<CourseCatalogEvent, CourseCatalogState> {
  final GetCourses getCourses;
  final SearchCourses searchCourses;

  CourseCatalogBloc(this.getCourses, this.searchCourses) : super(CourseCatalogInitial()) {
    on<CourseCatalogLoadEvent>(_onLoadCourses);
    on<CourseCatalogSearchEvent>(_onSearchCourses, transformer: debounce(_duration));
  }

  Future<void> _onLoadCourses(CourseCatalogLoadEvent event, Emitter<CourseCatalogState> emit) async {
    emit(CourseCatalogLoading());
    final result = await getCourses(category: event.category);
    result.fold(
      (failure) => emit(CourseCatalogError(failure.message)),
      (courses) => emit(CourseCatalogLoaded(courses)),
    );
  }

  Future<void> _onSearchCourses(CourseCatalogSearchEvent event, Emitter<CourseCatalogState> emit) async {
    emit(CourseCatalogLoading());
    final result = await searchCourses(event.query);
    result.fold(
      (failure) => emit(CourseCatalogError(failure.message)),
      (courses) => emit(CourseCatalogLoaded(courses)),
    );
  }
}
