import 'package:equatable/equatable.dart';

class LearningStats extends Equatable {
  final int completedCourses;
  final int hoursSpent;
  final int certificatesEarned;
  final List<double> weeklyActivity;

  const LearningStats({
    required this.completedCourses,
    required this.hoursSpent,
    required this.certificatesEarned,
    required this.weeklyActivity,
  });

  @override
  List<Object?> get props => [completedCourses, hoursSpent, certificatesEarned, weeklyActivity];
}
