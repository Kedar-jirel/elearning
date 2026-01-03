import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/learning_stats.dart';
import '../../../../domain/usecases/assessment/assessment_usecases.dart';

part 'analytics_event.dart';
part 'analytics_state.dart';

@injectable
class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final GetLearningStats getLearningStats;

  AnalyticsBloc(this.getLearningStats) : super(AnalyticsInitial()) {
    on<AnalyticsLoadEvent>(_onLoadStats);
  }

  Future<void> _onLoadStats(AnalyticsLoadEvent event, Emitter<AnalyticsState> emit) async {
    emit(AnalyticsLoading());
    final result = await getLearningStats();
    result.fold(
      (failure) => emit(AnalyticsError(failure.message)),
      (stats) => emit(AnalyticsLoaded(stats)),
    );
  }
}
