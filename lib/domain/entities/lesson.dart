import 'package:equatable/equatable.dart';

class Lesson extends Equatable {
  final String id;
  final String title;
  final String duration;
  final bool isCompleted;

  const Lesson({
    required this.id,
    required this.title,
    required this.duration,
    required this.isCompleted,
  });

  @override
  List<Object?> get props => [id, title, duration, isCompleted];
}
