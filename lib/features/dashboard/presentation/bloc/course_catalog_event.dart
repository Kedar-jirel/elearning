part of 'course_catalog_bloc.dart';

abstract class CourseCatalogEvent extends Equatable {
  const CourseCatalogEvent();
  @override
  List<Object> get props => [];
}

class CourseCatalogLoadEvent extends CourseCatalogEvent {
  final String? category;
  const CourseCatalogLoadEvent({this.category});
}

class CourseCatalogSearchEvent extends CourseCatalogEvent {
  final String query;
  const CourseCatalogSearchEvent(this.query);
}
