import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/course.dart';
import '../../../../domain/usecases/dashboard/get_featured_courses.dart';
import '../../../../domain/usecases/dashboard/get_courses.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

@injectable
class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final GetFeaturedCourses getFeaturedCourses;
  final GetCourses getCourses;

  DashboardBloc(this.getFeaturedCourses, this.getCourses) : super(DashboardInitial()) {
    on<DashboardLoadEvent>(_onLoadDashboard);
  }

  Future<void> _onLoadDashboard(DashboardLoadEvent event, Emitter<DashboardState> emit) async {
    emit(DashboardLoading());

    // Fetch featured courses
    final featuredResult = await getFeaturedCourses();
    
    // Fetch recent courses (mocking with generic getCourses)
    final coursesResult = await getCourses();

    featuredResult.fold(
      (failure) => emit(DashboardError(failure.message)),
      (featured) {
        coursesResult.fold(
          (failure) => emit(DashboardError(failure.message)),
          (courses) {
            emit(DashboardLoaded(featuredCourses: featured, recentCourses: courses));
          },
        );
      },
    );
  }
}
