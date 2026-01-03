import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/enrolled_course_model.dart';
import '../models/course_detail_model.dart';

abstract class LearningDataSource {
  Future<List<EnrolledCourseModel>> getEnrolledCourses({required bool isCompleted});
  Future<CourseDetailModel> getCourseDetail(String courseId);
}

@LazySingleton(as: LearningDataSource)
class MockLearningDataSource implements LearningDataSource {
  @override
  Future<List<EnrolledCourseModel>> getEnrolledCourses({required bool isCompleted}) async {
    final String response = await rootBundle.loadString('assets/json/my_learning.json');
    final Map<String, dynamic> data = json.decode(response);
    final key = isCompleted ? 'completed' : 'ongoing';
    return (data[key] as List).map((json) => EnrolledCourseModel.fromJson(json)).toList();
  }

  @override
  Future<CourseDetailModel> getCourseDetail(String courseId) async {
    final String response = await rootBundle.loadString('assets/json/course_details.json');
    final Map<String, dynamic> data = json.decode(response);
    return CourseDetailModel.fromJson(data);
  }
}
