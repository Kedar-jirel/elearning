import 'package:equatable/equatable.dart';
import 'lesson.dart';

class CourseDetail extends Equatable {
  final String id;
  final String title;
  final String description;
  final Instructor instructor;
  final double rating;
  final int enrolledCount;
  final List<Lesson> lessons;
  final List<Review> reviews;

  const CourseDetail({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    required this.rating,
    required this.enrolledCount,
    required this.lessons,
    required this.reviews,
  });

  @override
  List<Object?> get props => [id, title, description, instructor, rating, enrolledCount, lessons, reviews];
}

class Instructor extends Equatable {
  final String id;
  final String name;
  final String avatarUrl;
  final String bio;

  const Instructor({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.bio,
  });

  @override
  List<Object?> get props => [id, name, avatarUrl, bio];
}

class Review extends Equatable {
  final String id;
  final String userName;
  final String userAvatarUrl;
  final double rating;
  final String comment;

  const Review({
    required this.id,
    required this.userName,
    required this.userAvatarUrl,
    required this.rating,
    required this.comment,
  });

  @override
  List<Object?> get props => [id, userName, userAvatarUrl, rating, comment];
}
