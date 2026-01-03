import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../../../core/error/failures.dart';
import '../../entities/notification.dart';
import '../../entities/discussion_post.dart';
import '../../repositories/social_repository.dart';

@lazySingleton
class GetNotifications {
  final SocialRepository repository;

  GetNotifications(this.repository);

  Future<Either<Failure, List<AppNotification>>> call() async {
    return await repository.getNotifications();
  }
}

@lazySingleton
class MarkNotificationRead {
  final SocialRepository repository;

  MarkNotificationRead(this.repository);

  Future<Either<Failure, void>> call(String id) async {
    return await repository.markNotificationAsRead(id);
  }
}

@lazySingleton
class GetDiscussionThreads {
  final SocialRepository repository;

  GetDiscussionThreads(this.repository);

  Future<Either<Failure, List<DiscussionPost>>> call(String courseId) async {
    return await repository.getDiscussionThreads(courseId);
  }
}

@lazySingleton
class PostReply {
  final SocialRepository repository;

  PostReply(this.repository);

  Future<Either<Failure, void>> call(String threadId, String content) async {
    return await repository.postReply(threadId, content);
  }
}
