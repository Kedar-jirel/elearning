part of 'notification_bloc.dart';

abstract class NotificationEvent extends Equatable {
  const NotificationEvent();
  @override
  List<Object> get props => [];
}

class NotificationLoadEvent extends NotificationEvent {}

class NotificationMarkReadEvent extends NotificationEvent {
  final String id;
  const NotificationMarkReadEvent(this.id);
  @override
  List<Object> get props => [id];
}
