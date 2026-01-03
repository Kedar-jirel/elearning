import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../../../domain/entities/course_detail.dart';
import '../presentation/bloc/course_detail_bloc.dart';

class CourseDetailScreen extends StatelessWidget {
  final String courseId;

  const CourseDetailScreen({super.key, this.courseId = '1'}); // Default ID for now if called without it

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CourseDetailBloc>()..add(CourseDetailLoadEvent(courseId)),
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: BlocBuilder<CourseDetailBloc, CourseDetailState>(
          builder: (context, state) {
            if (state is CourseDetailLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is CourseDetailError) {
              return Center(child: Text(state.message));
            } else if (state is CourseDetailLoaded) {
              final detail = state.detail;
              return DefaultTabController(
                length: 4,
                child: NestedScrollView(
                  headerSliverBuilder: (context, innerBoxIsScrolled) {
                    return [
                      SliverAppBar(
                        expandedHeight: 250.0,
                        floating: false,
                        pinned: true,
                        flexibleSpace: FlexibleSpaceBar(
                          background: Image.network(
                            'https://images.unsplash.com/photo-1542831371-29b0f74f9713?q=80&w=2070&auto=format&fit=crop', // Mock thumbnail
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.broken_image, size: 60)),
                          ),
                        ),
                        leading: const CustomBackButton(color: AppColors.deepBlue),
                        actions: [
                          IconButton(icon: const Icon(Icons.share), onPressed: () {}),
                          IconButton(icon: const Icon(Icons.bookmark_border), onPressed: () {}),
                        ],
                      ),
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildHeader(context, detail),
                              const SizedBox(height: 24),
                              _buildEnrollButton(context, detail),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      ),
                      SliverPersistentHeader(
                        pinned: true,
                        delegate: _SliverAppBarDelegate(
                          const TabBar(
                            labelColor: AppColors.deepBlue,
                            unselectedLabelColor: AppColors.textSecondary,
                            indicatorColor: AppColors.deepBlue,
                            tabs: [
                              Tab(text: 'Overview'),
                              Tab(text: 'Syllabus'),
                              Tab(text: 'Instructor'),
                              Tab(text: 'Reviews'),
                            ],
                          ),
                        ),
                      ),
                    ];
                  },
                  body: TabBarView(
                    children: [
                      _OverviewTab(detail),
                      _SyllabusTab(detail),
                      _InstructorTab(detail),
                      _ReviewsTab(detail),
                    ],
                  ),
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, CourseDetail detail) {
    // Mock bestseller check
    final bool isBestseller = detail.rating > 4.5;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isBestseller)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.deepBlue.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: const Text(
              'BESTSELLER',
              style: TextStyle(color: AppColors.deepBlue, fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
        const SizedBox(height: 12),
        Text(
          detail.title,
          style: Theme.of(context).textTheme.displayMedium,
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(Icons.star, color: Colors.amber, size: 20),
            Text(' ${detail.rating}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(' (${detail.reviews.length} reviews)', style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Created by ${detail.instructor.name}',
          style: const TextStyle(color: AppColors.textSecondary),
        ),
      ],
    );
  }

  Widget _buildEnrollButton(BuildContext context, CourseDetail detail) {
    return Column(
      children: [
        Row(
          children: [
            const Text(
              '\$84.99', // Mock price
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 12),
            // Assuming original price exists or calculating discount logic
            const Spacer(),
            // Assuming discount logic
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
          ),
          child: const Text('Enroll Now'),
        ),
      ],
    );
  }
}

class _OverviewTab extends StatelessWidget {
  final CourseDetail detail;
  const _OverviewTab(this.detail);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'What you\'ll learn',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          // Mapping dynamic learning points if available, else static for now or detail.description
          Text(detail.description),
        ],
      ),
    );
  }
}

class _SyllabusTab extends StatelessWidget {
  final CourseDetail detail;
  const _SyllabusTab(this.detail);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: detail.lessons.length, // Assuming lessons are at top level or grouped
      itemBuilder: (context, index) {
        final lesson = detail.lessons[index];
        return ListTile(
            leading: const Icon(Icons.play_circle_outline),
            title: Text(lesson.title),
            trailing: Text(lesson.duration),
        );
      },
    );
  }
}

class _InstructorTab extends StatelessWidget {
  final CourseDetail detail;
  const _InstructorTab(this.detail);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ListView(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: AppColors.lightGray,
                backgroundImage: NetworkImage(detail.instructor.avatarUrl),
                onBackgroundImageError: (exception, stackTrace) {},
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(detail.instructor.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text(detail.instructor.bio, style: const TextStyle(color: AppColors.textSecondary), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            detail.instructor.bio,
            style: const TextStyle(height: 1.5),
          ),
        ],
      ),
    );
  }
}

class _ReviewsTab extends StatelessWidget {
  final CourseDetail detail;
  const _ReviewsTab(this.detail);

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: detail.reviews.length,
      separatorBuilder: (context, index) => const Divider(),
      itemBuilder: (context, index) {
        final review = detail.reviews[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  backgroundColor: AppColors.lightGray,
                  backgroundImage: NetworkImage(review.userAvatarUrl),
                  onBackgroundImageError: (exception, stackTrace) {},
                  child: const Icon(Icons.person, size: 20),
                ),
                const SizedBox(width: 12),
                Text(review.userName, style: const TextStyle(fontWeight: FontWeight.bold)),
                const Spacer(),
                const Icon(Icons.star, color: Colors.amber, size: 16),
                Text(' ${review.rating}'),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              review.comment,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 8),
            const Text('2 days ago', style: TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        );
      },
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: AppColors.white,
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}
