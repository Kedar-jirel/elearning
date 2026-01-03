part of 'my_learning_bloc.dart';

abstract class MyLearningEvent extends Equatable {
  const MyLearningEvent();
  @override
  List<Object> get props => [];
}

class MyLearningLoadEvent extends MyLearningEvent {
  final bool isCompleted;
  const MyLearningLoadEvent({required this.isCompleted});
  @override
  List<Object> get props => [isCompleted];
}
