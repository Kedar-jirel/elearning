import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/error/failures.dart';
import '../../../../domain/entities/notification.dart';
import '../../../../domain/entities/discussion_post.dart';
import '../../../../domain/repositories/social_repository.dart';
import '../datasources/mock_social_datasource.dart';

@LazySingleton(as: SocialRepository)
class SocialRepositoryImpl implements SocialRepository {
  final SocialDataSource dataSource;

  SocialRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<AppNotification>>> getNotifications() async {
    try {
      final notifications = await dataSource.getNotifications();
      return Right(notifications);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> markNotificationAsRead(String id) async {
    try {
      await dataSource.markNotificationAsRead(id);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<DiscussionPost>>> getDiscussionThreads(String courseId) async {
    try {
      final threads = await dataSource.getDiscussionThreads(courseId);
      return Right(threads);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> postReply(String threadId, String content) async {
    try {
      await dataSource.postReply(threadId, content);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
