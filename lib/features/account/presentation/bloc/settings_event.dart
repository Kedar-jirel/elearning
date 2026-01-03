part of 'settings_bloc.dart';

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class SettingsLoadEvent extends SettingsEvent {}

class SettingsTogglePushNotification extends SettingsEvent {
  final bool value;
  const SettingsTogglePushNotification(this.value);
  @override
  List<Object> get props => [value];
}

class SettingsToggleEmailUpdates extends SettingsEvent {
  final bool value;
  const SettingsToggleEmailUpdates(this.value);
  @override
  List<Object> get props => [value];
}

class SettingsToggleDarkMode extends SettingsEvent {
  final bool value;
  const SettingsToggleDarkMode(this.value);
  @override
  List<Object> get props => [value];
}

class SettingsToggleWifiOnly extends SettingsEvent {
  final bool value;
  const SettingsToggleWifiOnly(this.value);
  @override
  List<Object> get props => [value];
}
