// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'course_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CourseModel _$CourseModelFromJson(Map<String, dynamic> json) => CourseModel(
  id: json['id'] as String,
  title: json['title'] as String,
  instructor: json['instructor'] as String,
  thumbnailUrl: json['thumbnailUrl'] as String,
  rating: (json['rating'] as num).toDouble(),
  duration: json['duration'] as String,
  category: json['category'] as String,
  price: (json['price'] as num).toDouble(),
);

Map<String, dynamic> _$CourseModelToJson(CourseModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'instructor': instance.instructor,
      'thumbnailUrl': instance.thumbnailUrl,
      'rating': instance.rating,
      'duration': instance.duration,
      'category': instance.category,
      'price': instance.price,
    };
