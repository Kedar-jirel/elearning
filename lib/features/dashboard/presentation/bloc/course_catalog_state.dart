part of 'course_catalog_bloc.dart';

abstract class CourseCatalogState extends Equatable {
  const CourseCatalogState();
  @override
  List<Object> get props => [];
}

class CourseCatalogInitial extends CourseCatalogState {}
class CourseCatalogLoading extends CourseCatalogState {}
class CourseCatalogLoaded extends CourseCatalogState {
  final List<Course> courses;
  const CourseCatalogLoaded(this.courses);
  @override
  List<Object> get props => [courses];
}
class CourseCatalogError extends CourseCatalogState {
  final String message;
  const CourseCatalogError(this.message);
  @override
  List<Object> get props => [message];
}
