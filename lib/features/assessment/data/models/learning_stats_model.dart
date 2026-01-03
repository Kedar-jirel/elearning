import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/learning_stats.dart';

part 'learning_stats_model.g.dart';

@JsonSerializable()
class LearningStatsModel extends LearningStats {
  const LearningStatsModel({
    @JsonKey(name: 'completedCourses') required super.completedCourses,
    @JsonKey(name: 'hoursSpent') required super.hoursSpent,
    @JsonKey(name: 'certificatesEarned') required super.certificatesEarned,
    @JsonKey(name: 'weeklyActivity') required super.weeklyActivity,
  });

  factory LearningStatsModel.fromJson(Map<String, dynamic> json) => _$LearningStatsModelFromJson(json);
  Map<String, dynamic> toJson() => _$LearningStatsModelToJson(this);
}
