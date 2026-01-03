import 'package:dartz/dartz.dart';
import 'package:elearning/core/error/api_error.dart';
import '../data/response/assessment/analytics.dart';

abstract class AnalyticsRepository {
  Future<Either<ApiError, UserAnalytics>> getUserAnalytics();
}
