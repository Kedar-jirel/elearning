import 'package:equatable/equatable.dart';

class Course extends Equatable {
  final String id;
  final String title;
  final String instructor;
  final double rating;
  final int reviews;
  final String price;
  final String image;
  final String category;

  const Course({
    required this.id,
    required this.title,
    required this.instructor,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.image,
    required this.category,
  });

  @override
  List<Object?> get props => [id, title, instructor, rating, reviews, price, image, category];
}
