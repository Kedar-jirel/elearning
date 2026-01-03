import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:elearning/domain/data/response/assessment/analytics.dart';
import 'package:elearning/domain/repository/analytics_repository.dart';

// Events
abstract class AnalyticsEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchAnalyticsRequested extends AnalyticsEvent {}

// States
abstract class AnalyticsState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AnalyticsInitial extends AnalyticsState {}
class AnalyticsLoading extends AnalyticsState {}
class AnalyticsLoaded extends AnalyticsState {
  final UserAnalytics analytics;
  AnalyticsLoaded(this.analytics);
  @override
  List<Object?> get props => [analytics];
}
class AnalyticsError extends AnalyticsState {
  final String message;
  AnalyticsError(this.message);
  @override
  List<Object?> get props => [message];
}

// BLoC
@injectable
class AnalyticsBloc extends Bloc<AnalyticsEvent, AnalyticsState> {
  final AnalyticsRepository _repository;

  AnalyticsBloc(this._repository) : super(AnalyticsInitial()) {
    on<FetchAnalyticsRequested>(_onFetchAnalyticsRequested);
  }

  Future<void> _onFetchAnalyticsRequested(FetchAnalyticsRequested event, Emitter<AnalyticsState> emit) async {
    emit(AnalyticsLoading());
    final result = await _repository.getUserAnalytics();
    result.fold(
      (error) => emit(AnalyticsError(error.message)),
      (analytics) => emit(AnalyticsLoaded(analytics)),
    );
  }
}
