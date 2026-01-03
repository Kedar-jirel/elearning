import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'settings_event.dart';
part 'settings_state.dart';

@injectable
class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(const SettingsState()) {
    on<SettingsLoadEvent>((event, emit) {
      // In a real app, load from preferences
      emit(state);
    });

    on<SettingsTogglePushNotification>((event, emit) {
      emit(state.copyWith(pushNotifications: event.value));
    });

    on<SettingsToggleEmailUpdates>((event, emit) {
      emit(state.copyWith(emailUpdates: event.value));
    });

    on<SettingsToggleDarkMode>((event, emit) {
      emit(state.copyWith(darkMode: event.value));
    });

    on<SettingsToggleWifiOnly>((event, emit) {
      emit(state.copyWith(downloadWifiOnly: event.value));
    });
  }
}
