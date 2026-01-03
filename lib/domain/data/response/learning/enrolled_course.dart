import 'package:equatable/equatable.dart';
import '../course.dart';

class EnrolledCourse extends Equatable {
  final Course course;
  final double progress;
  final String lastAccessed;

  const EnrolledCourse({
    required this.course,
    required this.progress,
    required this.lastAccessed,
  });

  @override
  List<Object?> get props => [course, progress, lastAccessed];
}
