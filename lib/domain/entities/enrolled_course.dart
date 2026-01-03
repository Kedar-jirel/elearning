import 'package:equatable/equatable.dart';

class EnrolledCourse extends Equatable {
  final String id;
  final String title;
  final String instructor;
  final String thumbnailUrl;
  final double progress;
  final String percent;
  final String? lastAccessed;
  final String? completedDate;
  final String? certificateUrl;

  const EnrolledCourse({
    required this.id,
    required this.title,
    required this.instructor,
    required this.thumbnailUrl,
    this.progress = 0.0,
    required this.percent,
    this.lastAccessed,
    this.completedDate,
    this.certificateUrl,
  });

  @override
  List<Object?> get props => [id, title, instructor, thumbnailUrl, progress, percent, lastAccessed, completedDate, certificateUrl];
}
