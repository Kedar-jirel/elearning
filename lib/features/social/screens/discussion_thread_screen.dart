import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../presentation/bloc/discussion_bloc.dart';
import '../../../../domain/entities/discussion_post.dart';

class DiscussionThreadScreen extends StatelessWidget {
  final DiscussionPost thread;

  const DiscussionThreadScreen({super.key, required this.thread});

  @override
  Widget build(BuildContext context) {
    final TextEditingController replyController = TextEditingController();

    return BlocProvider(
      create: (context) => getIt<DiscussionBloc>(), // We just need it for replying, maybe loading too if details needed
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text('Thread'),
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildOriginalPost(thread),
                  const Divider(height: 32),
                  Text('Replies (${thread.replies.length})', style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  ...thread.replies.map((reply) => _buildReply(reply)),
                ],
              ),
            ),
            _buildCommentInput(context, replyController),
          ],
        ),
      ),
    );
  }

  Widget _buildOriginalPost(DiscussionPost thread) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundColor: AppColors.lightGray,
              radius: 20,
              backgroundImage: NetworkImage(thread.userAvatarUrl),
              onBackgroundImageError: (exception, stackTrace) {},
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(thread.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(_formatTime(thread.timestamp), style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Title logic removed or needs to be part of content/DiscusionPost
        Text(
          thread.content,
          style: const TextStyle(height: 1.5, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildReply(DiscussionPost reply) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppColors.lightGray,
            radius: 16,
            backgroundImage: NetworkImage(reply.userAvatarUrl),
            onBackgroundImageError: (exception, stackTrace) {},
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(reply.userName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    const SizedBox(width: 8),
                    Text(_formatTime(reply.timestamp), style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(reply.content, style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.thumb_up_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    const Text('Helpful', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    const SizedBox(width: 16),
                    const Text('Reply', style: TextStyle(color: AppColors.deepBlue, fontSize: 11, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentInput(BuildContext context, TextEditingController controller) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.lightGray,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Add a reply...',
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              backgroundColor: AppColors.deepBlue,
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.white, size: 20),
                onPressed: () {
                   final content = controller.text;
                   if (content.isNotEmpty) {
                     context.read<DiscussionBloc>().add(DiscussionPostReplyEvent(thread.id, content));
                     controller.clear();
                     // Ideally we would listen to state change to show success/loading
                   }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime timestamp) {
    final diff = DateTime.now().difference(timestamp);
    if (diff.inDays > 0) return '${diff.inDays}d ago';
    if (diff.inHours > 0) return '${diff.inHours}h ago';
    if (diff.inMinutes > 0) return '${diff.inMinutes}m ago';
    return 'Just now';
  }
}
