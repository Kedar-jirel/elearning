import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class DownloadedContentList extends StatelessWidget {
  const DownloadedContentList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppColors.lightGray,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                const Icon(Icons.play_arrow, color: AppColors.deepBlue),
              ],
            ),
            title: Text(
              _getCourseTitle(index),
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(_getLessonTitle(index), style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 4),
                Text('128 MB • Downloaded', style: TextStyle(color: AppColors.success, fontSize: 11, fontWeight: FontWeight.bold)),
              ],
            ),
            trailing: PopupMenuButton(
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'play', child: Text('Play')),
                const PopupMenuItem(value: 'delete', child: Text('Delete')),
              ],
            ),
          ),
        );
      },
    );
  }

  String _getCourseTitle(int index) {
    final titles = [
      'Adobe Illustrator Mastery',
      'Python for Data Science',
      'Flutter UI Implementation',
      'Marketing Strategies 2026'
    ];
    return titles[index % titles.length];
  }

  String _getLessonTitle(int index) {
    return 'Lesson ${index + 2}: Advanced Techniques';
  }
}
