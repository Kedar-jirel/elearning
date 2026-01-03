import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../entities/notification.dart';
import '../entities/discussion_post.dart';

abstract class SocialRepository {
  Future<Either<Failure, List<AppNotification>>> getNotifications();
  Future<Either<Failure, void>> markNotificationAsRead(String id);
  Future<Either<Failure, List<DiscussionPost>>> getDiscussionThreads(String courseId);
  Future<Either<Failure, void>> postReply(String threadId, String content);
}
