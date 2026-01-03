import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/core/error/api_error.dart';
import 'package:elearning/core/network/network_service.dart';
import 'package:elearning/domain/data/response/assessment/analytics.dart';
import 'package:elearning/domain/repository/analytics_repository.dart';
import '../models/analytics_model.dart';

@LazySingleton(as: AnalyticsRepository)
class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final NetworkService _networkService;

  AnalyticsRepositoryImpl(this._networkService);

  @override
  Future<Either<ApiError, UserAnalytics>> getUserAnalytics() async {
    try {
      final response = await _networkService.get('/assessment/analytics');
      if (response.statusCode == 200) {
        return Right(UserAnalyticsModel.fromJson(response.data).toEntity());
      }
      return Left(ApiError(message: 'Failed to fetch analytics'));
    } catch (e) {
      return Left(ApiError(message: e.toString()));
    }
  }
}
