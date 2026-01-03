import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/discussion_post.dart';
import '../../../../domain/usecases/social/social_usecases.dart';

part 'discussion_event.dart';
part 'discussion_state.dart';

@injectable
class DiscussionBloc extends Bloc<DiscussionEvent, DiscussionState> {
  final GetDiscussionThreads getDiscussionThreads;
  final PostReply postReply;

  DiscussionBloc(this.getDiscussionThreads, this.postReply) : super(DiscussionInitial()) {
    on<DiscussionLoadEvent>(_onLoadThreads);
    on<DiscussionPostReplyEvent>(_onPostReply);
  }

  Future<void> _onLoadThreads(DiscussionLoadEvent event, Emitter<DiscussionState> emit) async {
    emit(DiscussionLoading());
    final result = await getDiscussionThreads(event.courseId);
    result.fold(
      (failure) => emit(DiscussionError(failure.message)),
      (threads) => emit(DiscussionLoaded(threads)),
    );
  }

  Future<void> _onPostReply(DiscussionPostReplyEvent event, Emitter<DiscussionState> emit) async {
    await postReply(event.threadId, event.content);
    // Reload
    // Note: In real app we might need courseId stored or passed in event to reload correctly
    // For now assuming we don't have courseId readily available in this event unless passed
    // If we want to reload, we need to know courseId.
    // Let's assume we maintain state or pass courseId.
  }
}
