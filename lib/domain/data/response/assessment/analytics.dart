import 'package:equatable/equatable.dart';

class StudyTimeData extends Equatable {
  final String day;
  final double hours;

  const StudyTimeData({required this.day, required this.hours});

  @override
  List<Object?> get props => [day, hours];
}

class UserAnalytics extends Equatable {
  final List<StudyTimeData> weeklyStudyTime;
  final double courseCompletionPercentage;
  final int coursesInProgress;
  final int completedCourses;
  final int certificatesEarned;

  const UserAnalytics({
    required this.weeklyStudyTime,
    required this.courseCompletionPercentage,
    required this.coursesInProgress,
    required this.completedCourses,
    required this.certificatesEarned,
  });

  @override
  List<Object?> get props => [
        weeklyStudyTime,
        courseCompletionPercentage,
        coursesInProgress,
        completedCourses,
        certificatesEarned,
      ];
}
