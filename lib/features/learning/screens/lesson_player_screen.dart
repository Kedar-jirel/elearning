import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../assessment/screens/quiz_screen.dart';
import '../../social/screens/discussion_thread_screen.dart';
import 'pdf_viewer_screen.dart';
import 'video_player_widget.dart';
import '../../../../domain/entities/discussion_post.dart';

class LessonPlayerScreen extends StatelessWidget {
  const LessonPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text('Lesson Player'),
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        body: Column(
          children: [
            const VideoPlayerWidget(), // Custom widget implementation
            const TabBar(
              labelColor: AppColors.deepBlue,
              indicatorColor: AppColors.deepBlue,
              isScrollable: true,
              tabs: [
                Tab(icon: Icon(Icons.videocam), text: 'Videos'),
                Tab(icon: Icon(Icons.note), text: 'Notes'),
                Tab(icon: Icon(Icons.quiz), text: 'Quizzes'),
                Tab(icon: Icon(Icons.forum), text: 'Discussion'),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildVideoList(),
                  _buildNotesArea(context),
                  _buildQuizList(context),
                  _buildDiscussionBoard(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideoList() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 8,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.play_circle_fill, color: AppColors.deepBlue),
          title: Text('Video Lesson ${index + 1}: Core Concepts'),
          subtitle: const Text('12:45'),
          trailing: const Icon(Icons.download_for_offline_outlined),
          onTap: () {},
        );
      },
    );
  }

  Widget _buildNotesArea(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Lecture Notes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Expanded(
            child: SingleChildScrollView(
              child: Text(
                '• Introduction to the framework.\n'
                '• Setting up the development environment.\n'
                '• Understanding the basic architecture.\n'
                '• Exploring key components and their roles.\n'
                '• Practical examples and code snippets.',
                style: TextStyle(height: 1.8),
              ),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const PdfViewerScreen(title: 'Lecture Notes'),
                ),
              );
            },
            icon: const Icon(Icons.picture_as_pdf),
            label: const Text('Download PDF Notes'),
            style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizList(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 2,
      itemBuilder: (context, index) {
        return Card(
          child: ListTile(
            title: Text('Module ${index + 1} Quiz'),
            subtitle: const Text('10 Questions • 15 Minutes'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const QuizScreen()),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDiscussionBoard(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add_comment),
            label: const Text('Ask a Question'),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: AppColors.white,
              foregroundColor: AppColors.deepBlue,
              side: const BorderSide(color: AppColors.deepBlue),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: 4,
            itemBuilder: (context, index) {
              const title = 'Question about the build process?';
              return Column(
                children: [
                  ListTile(
                    leading: const CircleAvatar(backgroundColor: AppColors.lightGray),
                    title: const Text(title),
                    subtitle: const Text('Asked by User • 2 replies'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      final mockThread = DiscussionPost(
                        id: 'mock_thread_$index',
                        userId: 'user_1',
                        userName: 'User',
                        userAvatarUrl: 'https://i.pravatar.cc/150?img=60',
                        content: title,
                        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
                        replies: const [],
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DiscussionThreadScreen(thread: mockThread),
                        ),
                      );
                    },
                  ),
                  const Divider(),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}
