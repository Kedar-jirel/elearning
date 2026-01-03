part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();
  
  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final List<Course> featuredCourses;
  final List<Course> recentCourses;

  const DashboardLoaded({
    required this.featuredCourses,
    required this.recentCourses,
  });

  @override
  List<Object> get props => [featuredCourses, recentCourses];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object> get props => [message];
}
