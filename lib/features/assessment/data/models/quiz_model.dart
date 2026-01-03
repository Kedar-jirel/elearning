import 'package:json_annotation/json_annotation.dart';
import '../../../../domain/entities/quiz.dart';

part 'quiz_model.g.dart';

@JsonSerializable()
class QuizModel extends Quiz {
  const QuizModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'title') required super.title,
    @JsonKey(name: 'duration') required super.duration,
    @JsonKey(name: 'totalQuestions') required super.totalQuestions,
    @JsonKey(name: 'questions') required List<QuestionModel> super.questions,
  });

  @override
  @JsonKey(name: 'questions', toJson: _questionsToJson)
  List<Question> get questions => super.questions;

  factory QuizModel.fromJson(Map<String, dynamic> json) => _$QuizModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuizModelToJson(this);
}

List<Map<String, dynamic>> _questionsToJson(List<Question> questions) => 
    questions.map((e) => (e as QuestionModel).toJson()).toList();

@JsonSerializable()
class QuestionModel extends Question {
  const QuestionModel({
    @JsonKey(name: 'id') required super.id,
    @JsonKey(name: 'text') required super.text,
    @JsonKey(name: 'options') required super.options,
    @JsonKey(name: 'correctOptionIndex') required super.correctOptionIndex,
  });

  factory QuestionModel.fromJson(Map<String, dynamic> json) => _$QuestionModelFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);
}
