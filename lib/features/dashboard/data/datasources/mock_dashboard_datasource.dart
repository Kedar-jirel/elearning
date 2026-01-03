import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/course_model.dart';

abstract class DashboardDataSource {
  Future<List<CourseModel>> getCourses();
}

@LazySingleton(as: DashboardDataSource)
class MockDashboardDataSource implements DashboardDataSource {
  @override
  Future<List<CourseModel>> getCourses() async {
    final String response = await rootBundle.loadString('assets/json/courses.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => CourseModel.fromJson(json)).toList();
  }
}
