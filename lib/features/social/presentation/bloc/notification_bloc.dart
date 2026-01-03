import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../domain/entities/notification.dart';
import '../../../../domain/usecases/social/social_usecases.dart';

part 'notification_event.dart';
part 'notification_state.dart';

@injectable
class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  final GetNotifications getNotifications;
  final MarkNotificationRead markNotificationRead;

  NotificationBloc(this.getNotifications, this.markNotificationRead) : super(NotificationInitial()) {
    on<NotificationLoadEvent>(_onLoadNotifications);
    on<NotificationMarkReadEvent>(_onMarkRead);
  }

  Future<void> _onLoadNotifications(NotificationLoadEvent event, Emitter<NotificationState> emit) async {
    emit(NotificationLoading());
    final result = await getNotifications();
    result.fold(
      (failure) => emit(NotificationError(failure.message)),
      (notifications) => emit(NotificationLoaded(notifications)),
    );
  }

  Future<void> _onMarkRead(NotificationMarkReadEvent event, Emitter<NotificationState> emit) async {
    // Optimistic update or reload
    await markNotificationRead(event.id);
    add(NotificationLoadEvent());
  }
}
