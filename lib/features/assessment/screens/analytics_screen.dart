import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../core/di/injection.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/custom_back_button.dart';
import '../presentation/bloc/analytics_bloc.dart';
import '../../../../domain/entities/learning_stats.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AnalyticsBloc>()..add(AnalyticsLoadEvent()),
      child: Scaffold(
        backgroundColor: AppColors.lightGray,
        appBar: AppBar(
          leading: const CustomBackButton(),
          title: const Text('My Progress'),
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        body: BlocBuilder<AnalyticsBloc, AnalyticsState>(
          builder: (context, state) {
            if (state is AnalyticsLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is AnalyticsError) {
              return Center(child: Text(state.message));
            } else if (state is AnalyticsLoaded) {
              final stats = state.stats;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSummaryCards(stats),
                    const SizedBox(height: 24),
                    const Text(
                      'Study Time (Hours)',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    _buildStudyTimeChart(stats.weeklyActivity),
                    const SizedBox(height: 24),
                    const Text(
                      'Course Completion',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    _buildCompletionRings(),
                    const SizedBox(height: 100), // Spacing
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  Widget _buildSummaryCards(LearningStats stats) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard('Finished', stats.completedCourses.toString(), Icons.check_circle_outline, AppColors.success),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildStatCard('Certificates', stats.certificatesEarned.toString(), Icons.card_membership, AppColors.deepBlue),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            label,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildStudyTimeChart(List<double> weeklyActivity) {
    // Ensure we have enough data points, pad with 0 if needed or trim
    final data = weeklyActivity.length >= 7 ? weeklyActivity.sublist(0, 7) : [...weeklyActivity, ...List.filled(7 - weeklyActivity.length, 0.0)];

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 10,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                  if (value.toInt() >= 0 && value.toInt() < days.length) {
                     return Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(days[value.toInt()], style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: const FlGridData(show: false),
          borderData: FlBorderData(show: false),
          barGroups: List.generate(data.length, (index) => _makeGroupData(index, data[index])),
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          color: AppColors.deepBlue,
          width: 12,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }

  Widget _buildCompletionRings() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildPieChart('UI Design', 75, AppColors.deepBlue),
          _buildPieChart('Dart', 40, AppColors.accentOrange),
          _buildPieChart('Firebase', 15, AppColors.maroon),
        ],
      ),
    );
  }

  Widget _buildPieChart(String label, double percent, Color color) {
    return Column(
      children: [
        SizedBox(
          height: 60,
          width: 60,
          child: PieChart(
            PieChartData(
              sectionsSpace: 0,
              centerSpaceRadius: 20,
              sections: [
                PieChartSectionData(
                  color: color,
                  value: percent,
                  title: '',
                  radius: 10,
                ),
                PieChartSectionData(
                  color: AppColors.lightGray,
                  value: 100 - percent,
                  title: '',
                  radius: 10,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
        Text('${percent.toInt()}%', style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
