part of 'discussion_bloc.dart';

abstract class DiscussionState extends Equatable {
  const DiscussionState();
  @override
  List<Object> get props => [];
}

class DiscussionInitial extends DiscussionState {}
class DiscussionLoading extends DiscussionState {}
class DiscussionLoaded extends DiscussionState {
  final List<DiscussionPost> threads;
  const DiscussionLoaded(this.threads);
  @override
  List<Object> get props => [threads];
}
class DiscussionError extends DiscussionState {
  final String message;
  const DiscussionError(this.message);
  @override
  List<Object> get props => [message];
}
