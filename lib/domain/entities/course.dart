import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final String id;
  final String title;
  final String instructor;
  final String thumbnailUrl;
  final double rating;
  final String duration;
  final String category;
  final double price;

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.thumbnailUrl,
    required this.rating,
    required this.duration,
    required this.category,
    required this.price,
  });

  @override
  List<Object?> get props => [
    id,
    title,
    instructor,
    thumbnailUrl,
    rating,
    duration,
    category,
    price,
  ];
}
