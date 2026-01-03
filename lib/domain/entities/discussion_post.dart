import 'package:equatable/equatable.dart';

class DiscussionPost extends Equatable {
  final String id;
  final String userId;
  final String userName;
  final String userAvatarUrl;
  final String content;
  final DateTime timestamp;
  final List<DiscussionPost> replies;

  const DiscussionPost({
    required this.id,
    required this.userId,
    required this.userName,
    required this.userAvatarUrl,
    required this.content,
    required this.timestamp,
    this.replies = const [],
  });

  @override
  List<Object?> get props => [id, userId, userName, userAvatarUrl, content, timestamp, replies];
}
