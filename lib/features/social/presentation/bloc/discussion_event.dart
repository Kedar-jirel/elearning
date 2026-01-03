part of 'discussion_bloc.dart';

abstract class DiscussionEvent extends Equatable {
  const DiscussionEvent();
  @override
  List<Object> get props => [];
}

class DiscussionLoadEvent extends DiscussionEvent {
  final String courseId;
  const DiscussionLoadEvent(this.courseId);
  @override
  List<Object> get props => [courseId];
}

class DiscussionPostReplyEvent extends DiscussionEvent {
  final String threadId;
  final String content;
  const DiscussionPostReplyEvent(this.threadId, this.content);
  @override
  List<Object> get props => [threadId, content];
}
