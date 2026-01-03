import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../presentation/bloc/my_learning_bloc.dart';
import 'certificate_screen.dart';
import 'downloaded_content_list.dart';
import 'lesson_player_screen.dart';

class MyLearningScreen extends StatelessWidget {
  const MyLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppColors.lightGray,
        appBar: AppBar(
          title: const Text('My Learning'),
          backgroundColor: AppColors.white,
          elevation: 0,
          bottom: const TabBar(
            labelColor: AppColors.deepBlue,
            indicatorColor: AppColors.deepBlue,
            tabs: [
              Tab(text: 'Ongoing'),
              Tab(text: 'Completed'),
              Tab(text: 'Downloaded'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _OngoingCourses(),
            _CompletedCourses(),
            DownloadedContentList(),
          ],
        ),
      ),
    );
  }
}

class _OngoingCourses extends StatelessWidget {
  const _OngoingCourses();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MyLearningBloc>()..add(const MyLearningLoadEvent(isCompleted: false)),
      child: BlocBuilder<MyLearningBloc, MyLearningState>(
        builder: (context, state) {
          if (state is MyLearningLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyLearningError) {
            return Center(child: Text(state.message));
          } else if (state is MyLearningLoaded) {
            if (state.courses.isEmpty) {
              return const Center(child: Text("No ongoing courses. Start learning!"));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.courses.length,
              itemBuilder: (context, index) {
                final course = state.courses[index];
                return _buildCourseCard(
                  context,
                  course.title,
                  course.instructor,
                  course.progress,
                  '${(course.progress * 100).toInt()}%',
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCourseCard(BuildContext context, String title, String instructor, double progress, String percent) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const LessonPlayerScreen()),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.lightGray,
                borderRadius: BorderRadius.circular(8),
                image: const DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1561070791-2526d30994b5?ixlib=rb-4.0.3&auto=format&fit=crop&w=2000&q=80'),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    instructor,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress,
                          backgroundColor: AppColors.lightGray,
                          valueColor: const AlwaysStoppedAnimation<Color>(AppColors.deepBlue),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        percent,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
}

class _CompletedCourses extends StatelessWidget {
  const _CompletedCourses();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MyLearningBloc>()..add(const MyLearningLoadEvent(isCompleted: true)),
      child: BlocBuilder<MyLearningBloc, MyLearningState>(
        builder: (context, state) {
          if (state is MyLearningLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MyLearningError) {
            return Center(child: Text(state.message));
          } else if (state is MyLearningLoaded) {
            if (state.courses.isEmpty) {
              return const Center(child: Text("No completed courses yet."));
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.courses.length,
              itemBuilder: (context, index) {
                final course = state.courses[index];
                return Card(
                   margin: const EdgeInsets.only(bottom: 16),
                   child: ListTile(
                     contentPadding: const EdgeInsets.all(12),
                     leading: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                          image: const DecorationImage(
                            image: NetworkImage('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=2070&auto=format&fit=crop'),
                            fit: BoxFit.cover,
                          ),
                        ),
                        child: const Center(child: Icon(Icons.check_circle, color: AppColors.success)),
                     ),
                     title: Text(course.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                     subtitle: const Text('Certificate Available'), // Assuming derived from data
                     trailing: IconButton(
                       icon: const Icon(Icons.download),
                       onPressed: () {
                           Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CertificateScreen(courseTitle: course.title),
                            ),
                          );
                        },
                     ),
                   ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

