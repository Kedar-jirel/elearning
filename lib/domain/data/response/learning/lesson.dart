import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  final String id;
  final String title;
  final String duration;
  final bool isCompleted;
  final bool isLocked;
  final String? videoUrl;
  final String? pdfUrl;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    this.isCompleted = false,
    this.isLocked = false,
    this.videoUrl,
    this.pdfUrl,
  });

  @override
  List<Object?> get props => [id, title, duration, isCompleted, isLocked, videoUrl, pdfUrl];
}
