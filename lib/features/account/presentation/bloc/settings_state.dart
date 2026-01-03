part of 'settings_bloc.dart';

 class SettingsState extends Equatable {
  final bool pushNotifications;
  final bool emailUpdates;
  final bool darkMode;
  final bool downloadWifiOnly;

  const SettingsState({
    this.pushNotifications = true,
    this.emailUpdates = false,
    this.darkMode = false,
    this.downloadWifiOnly = true,
  });

  SettingsState copyWith({
    bool? pushNotifications,
    bool? emailUpdates,
    bool? darkMode,
    bool? downloadWifiOnly,
  }) {
    return SettingsState(
      pushNotifications: pushNotifications ?? this.pushNotifications,
      emailUpdates: emailUpdates ?? this.emailUpdates,
      darkMode: darkMode ?? this.darkMode,
      downloadWifiOnly: downloadWifiOnly ?? this.downloadWifiOnly,
    );
  }

  @override
  List<Object> get props => [pushNotifications, emailUpdates, darkMode, downloadWifiOnly];
}

class SettingsInitial extends SettingsState {}
